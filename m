From: "frenetic00" <frenetic00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: esphome: call to esptool fails because of missing pyserial module so firmware.factory.bin doesn't get created
Date: Fri, 03 Jan 2025 14:02:41 +0000
Message-ID: <370611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370611
X-GitHub-Login: frenetic00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

When installing a new configuration, the call to `esp32_create_combined_bin` in  [post_build.py.script](https://github.com/esphome/esphome/blob/dev/esphome/components/esp32/post_build.py.script#L26) fails because it can't find the `pyserial` module when calling the `esptool` library.

`firmware.factory.bin` file doesn't get created.

For `Install->Plug into this computer`, the UI throws a `Downloading firmware failed: 404` error.

For `Install->Manual Download` after `Clean build files`, you can't download the `Factory Format` because the file doesn't exist. The following error can be seen in the log:
```
esp32_create_combined_bin([".pioenvs/atom-echo/firmware.bin"], [".pioenvs/atom-echo/firmware.elf"])
Pyserial is not installed for /nix/store/zv1kaq7f1q20x62kbjv6pfjygw5jmwl6-python3-3.12.7/bin/python. Check the README for installation instructions.
Traceback (most recent call last):
  File "/var/lib/esphome/.platformio/packages/tool-esptoolpy/esptool.py", line 31, in <module>
    import esptool
  File "/var/lib/esphome/.platformio/packages/tool-esptoolpy/esptool/__init__.py", line 42, in <module>
    from esptool.cmds import (
  File "/var/lib/esphome/.platformio/packages/tool-esptoolpy/esptool/cmds.py", line 14, in <module>
    from .bin_image import ELFFile, ImageSegment, LoadFirmwareImage
  File "/var/lib/esphome/.platformio/packages/tool-esptoolpy/esptool/bin_image.py", line 14, in <module>
    from .loader import ESPLoader
  File "/var/lib/esphome/.platformio/packages/tool-esptoolpy/esptool/loader.py", line 21, in <module>
    import serial
ModuleNotFoundError: No module named 'serial'
```
## Steps To Reproduce

1. Enable ESPHome service module (NixOS 24.11 / ESPHome 2024.10.3)
```
{
  services.esphome = {
    enable = true;
    address = "192.168.1.100";
    port = 6052;
    usePing = true;
  };
}
```
Or run through `nix-shell`
```
mkdir esphome
nix-shell -p esphome --run "esphome dashboard --address 127.0.0.1 --port 8080 esphome"
```
2. Create a new device configuration yaml (uses the esp-idf platform)
```
packages:
  remote_package: github://esphome/wake-word-voice-assistants/m5stack-atom-echo/m5stack-atom-echo.yaml@24.11.1

substitutions:
  name: atom-echo
  friendly_name: M5Stack Atom Echo
  micro_wake_word_model: alexa
```
## Expected behavior

ESPHome should create `firmware.factory.bin` and allow you to install / download the firmware.

## Screenshots

## Additional context

When using the NixOS module, I've applied the workaround mentioned in #339557
I've also tried switching off Systemd DyanmicUser, with the following code but I still get the same issue regardless
```
{
  users = {
    users.esphome = {
      isNormalUser = true;
      group = "esphome";
      home = "/var/lib/esphome";
    };

    groups.esphome = {};
  };

  systemd.services.esphome.serviceConfig = {
    DynamicUser = lib.mkForce "off";
    ProtectSystem = lib.mkForce "off";
  };
}
```
## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.68, NixOS, 24.11 (Vicuna), 24.11.20241230.3ffbbdb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/nj8ah8wp5sxbah6qmqarv8cg7yrg7f0b-source`
```
## Notify maintainers

@globin
@mweinelt
@oddlama
@megheaiulian
@Stunkymonkey
@rhoriguchi
---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370611
