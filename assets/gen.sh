#!/bin/sh
# Generates the light/dark masthead SVGs from one template.
cd "$(dirname "$0")"
mk() { # $1=file $2=paper $3=ink $4=muted $5=rule $6=accent
cat > "$1" <<SVG
<svg xmlns="http://www.w3.org/2000/svg" width="1200" height="340" viewBox="0 0 1200 340" role="img" aria-label="Sushant Ipte, full-stack engineer">
  <style>
    .serif{font-family:Georgia,'Times New Roman',serif}
    .sans{font-family:'Helvetica Neue',Arial,sans-serif}
    .caps{letter-spacing:4px;font-size:13px;font-weight:600}
    .fade{opacity:0;animation:in .9s ease-out forwards}
    .d1{animation-delay:.1s}.d2{animation-delay:.35s}.d3{animation-delay:.6s}.d4{animation-delay:.85s}
    .cursor{animation:blink 1.1s steps(1) infinite}
    .bar{transform-origin:80px 0;transform:scaleX(0);animation:grow 1s .5s cubic-bezier(.2,.7,.2,1) forwards}
    @keyframes in{from{opacity:0;transform:translateY(8px)}to{opacity:1;transform:none}}
    @keyframes blink{50%{opacity:0}}
    @keyframes grow{to{transform:scaleX(1)}}
    @media (prefers-reduced-motion:reduce){.fade,.bar,.cursor{animation:none;opacity:1;transform:none}}
  </style>
  <rect width="1200" height="340" rx="14" fill="$2"/>
  <line x1="80" y1="58" x2="1120" y2="58" stroke="$3" stroke-width="2"/>
  <line x1="80" y1="64" x2="1120" y2="64" stroke="$5" stroke-width="1"/>
  <text x="80" y="44" class="sans caps fade d1" fill="$4">FULL-STACK ENGINEERING</text>
  <text x="600" y="44" class="sans caps fade d1" fill="$4" text-anchor="middle">MUMBAI · INDIA</text>
  <text x="1120" y="44" class="sans caps fade d1" fill="$4" text-anchor="end">7+ YEARS IN PRODUCTION</text>
  <text x="76" y="168" class="serif fade d2" font-size="92" font-weight="700" fill="$3">Sushant Ipte</text>
  <rect x="80" y="190" width="150" height="6" fill="$6" class="bar"/>
  <text x="80" y="242" class="serif fade d3" font-size="27" font-style="italic" fill="$3">Web platforms, APIs &amp; mobile apps — from the first schema to production.<tspan class="cursor" fill="$6" font-style="normal"> ▍</tspan></text>
  <line x1="80" y1="282" x2="1120" y2="282" stroke="$5" stroke-width="1"/>
  <text x="80" y="310" class="sans caps fade d4" fill="$6">TYPESCRIPT · NODE.JS · REACT · NEXT.JS · AWS</text>
  <text x="1120" y="310" class="sans caps fade d4" fill="$4" text-anchor="end">OPEN SOURCE @SCORMFLOW</text>
</svg>
SVG
}
mk masthead-light.svg '#f4f1ea' '#1c1b18' '#5c5850' '#d6cfc0' '#b23c12'
mk masthead-dark.svg  '#161512' '#f4f1ea' '#a8a294' '#3a372f' '#e0612f'

impact() { # $1=file $2=paper $3=ink $4=muted $5=rule $6=accent
cell() { # x num label1 label2 delay
cat <<C
  <g class="fade" style="animation-delay:$5s">
    <text x="$1" y="92" class="serif" font-size="58" font-weight="700" fill="\$ACC">$2</text>
    <text x="$1" y="128" class="sans" font-size="16" fill="\$INK">$3</text>
    <text x="$1" y="150" class="sans" font-size="16" fill="\$MUT">$4</text>
  </g>
C
}
{ cat <<SVG
<svg xmlns="http://www.w3.org/2000/svg" width="1200" height="200" viewBox="0 0 1200 200" role="img" aria-label="Impact: 60% faster API responses, 3x concurrent users, 1,000+ accessible learning modules, 4 weeks to stabilise an undocumented banking platform">
  <style>
    .serif{font-family:Georgia,'Times New Roman',serif}
    .sans{font-family:'Helvetica Neue',Arial,sans-serif}
    .caps{letter-spacing:4px;font-size:13px;font-weight:600}
    .fade{opacity:0;animation:in .8s ease-out forwards}
    @keyframes in{from{opacity:0;transform:translateY(8px)}to{opacity:1;transform:none}}
    @media (prefers-reduced-motion:reduce){.fade{animation:none;opacity:1}}
  </style>
  <rect width="1200" height="200" rx="14" fill="$2"/>
  <text x="80" y="34" class="sans caps" fill="$4">THE RECORD, IN NUMBERS</text>
  <line x1="318" y1="62" x2="318" y2="160" stroke="$5"/>
  <line x1="588" y1="62" x2="588" y2="160" stroke="$5"/>
  <line x1="858" y1="62" x2="858" y2="160" stroke="$5"/>
SVG
  cell 80 "60%" "faster API responses" "PHP monolith → Node services" .1
  cell 348 "3×" "more concurrent users" "same migration" .3
  cell 618 "1,000+" "accessible modules" "WCAG simulation platform" .5
  cell 888 "4 wks" "to stabilise an undocumented" "banking platform" .7
  echo "</svg>"; } | sed "s/\\\$ACC/$6/g; s/\\\$INK/$3/g; s/\\\$MUT/$4/g" > "$1"
}
impact impact-light.svg '#f4f1ea' '#1c1b18' '#5c5850' '#d6cfc0' '#b23c12'
impact impact-dark.svg  '#161512' '#f4f1ea' '#a8a294' '#3a372f' '#e0612f'
