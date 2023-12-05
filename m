From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: esphome: Component not found: font.
Date: Tue, 05 Dec 2023 19:44:10 +0000
Message-ID: <272334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272334
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
compilation fails with minimal example (see below). used to work in nixos 23.05, but is now broken on nixos 23.11 and master.
```
INFO ESPHome 2023.11.6
INFO Reading configuration /var/lib/esphome/test.yaml...
Failed config

font: [source /var/lib/esphome/test.yaml:36]
  
  Component not found: font.
  - file: weise-pixel.ttf
    id: digit_font
    size: 8
```
I tried patching the pillow version: https://github.com/NixOS/nixpkgs/compare/master...Stunkymonkey:nixpkgs:esphome-patch-pillow-10.1.0 But sadly the same result.

With the official docker image the compilation works.

### Steps To Reproduce
Steps to reproduce the behavior:
1. copy minimal example
2. compile
3. see error

### Expected behavior
compilation works.

### Screenshots
![Screenshot-2023-12-05_204039](https://github.com/NixOS/nixpkgs/assets/1315818/6a17ad09-6f7f-409c-b920-76f41dd1d735)

### Additional context
Minimal example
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
  - file: "weise-pixel.ttf"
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
### Notify maintainers
@globin @hexa @oddlama

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.1.21, NixOS, 24.05 (Uakari), 24.05.20231204.c542e2c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/f8lzbrj0yck7pa5yghwyyg9a1yl508qm-i6dl9wwr6hs6jb09lqjav5j663mm74ra-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/272334
