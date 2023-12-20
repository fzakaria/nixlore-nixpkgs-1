From: "ajaxbits" <ajaxbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: esphome: ESP32c3 error, cannot find libstdc++.so.6
Date: Wed, 20 Dec 2023 16:27:38 +0000
Message-ID: <275679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275679
X-GitHub-Login: ajaxbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I am attempting to build firmware for ESP32c3 with the NixOS module on esphome version 2023.11.6. My target is the [SwitchBot 15A plug](https://digiblur.com/wiki/devices/plugs/switchbot_15_amp_w1901400/).

When I go to build the firmware, I get the following error:
```console
  Running

   '/var/lib/esphome/.platformio/packages/tool-ninja/ninja' '--version'

  failed with:

   /var/lib/esphome/.platformio/packages/tool-ninja/ninja: error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable esphome like the following:
```nix
# configuration.nix
services.esphome = {
  enable = true;
};
```
2. Open web console and register new device
3. On the device entry on the dashboard, click the three dots -> `Clean Build Files` (not necessary, but an extra precaution).
4. Paste in the following yaml:
```yaml
esphome:
  name: test
  friendly_name: test
  platformio_options:
    board_build.mcu: esp32c3
    board_build.variant: esp32c3  

esp32:
  variant: ESP32C3
  board: esp32dev
  framework:
    type: esp-idf

logger:
api:
ota:

wifi:
  ssid: "admin"
  password: "password123"

captive_portal:
```
5. Save, then click `Install` -> `Manual Download`
6. Observe the error.

### Expected behavior
Successful download of ESPHome `.bin` file.

### Screenshots
https://github.com/NixOS/nixpkgs/assets/45179933/1b475473-0645-4a2c-8da5-43c553080985

### Notify maintainers
@globin
@hexa
@oddlama

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.6, NixOS, 23.11 (Tapir), 23.11.20231212.cf28ee2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/275679
