From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: esphome: Component not found: font.
Date: Thu, 28 Dec 2023 22:34:54 +0000
Message-ID: <272334.c1871588378@nixpkgs.nixlore.dev>
In-Reply-To: <272334@nixpkgs.nixlore.dev>
References: <272334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272334#issuecomment-1871588378
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is the "font" file missing? If yes, better use gfonts. sorry for that.

better Minimal example
```
esphome:
  name: test
  friendly_name: test

esp8266:
  board: nodemcuv2

# Enable logging
logger:

# Enable Home Assistant API
api:
  encryption:
    key: "NGYeKcZvhRMUV6dY0UrI+Kk0is0Si6MteS/awYxXk+Q="

ota:
  password: "940c7ad78caf2dc2257030fbfc1eef43"

wifi:
  ssid: !secret wifi_ssid
  password: !secret wifi_password

captive_portal:

# matrix
time:
  - platform: sntp
    id: sntp_time
    timezone: "Europe/Berlin"

spi:
  clk_pin: D1
  mosi_pin: D3

font:
  - file:
      type: gfonts
      family: Roboto
      weight: 900
    id: digit_font
    size: 8

display:
  - platform: max7219digit
    id: led_matrix
    scroll_enable: False
    cs_pin: D2
    num_chips: 4
    intensity: 0
    lambda: |-
      it.strftime(0, 1, id(digit_font), "%H:%M", id(sntp_time).now());
```
