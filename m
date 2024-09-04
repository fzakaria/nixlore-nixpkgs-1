From: "matt1432" <matt1432@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ESPHome module: Failure to compile firmware because of DynamicUsers
Date: Wed, 04 Sep 2024 14:44:23 +0000
Message-ID: <339557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339557
X-GitHub-Login: matt1432
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After setting up ESPHome, plugging in the device to the server and configuring its yaml configuration, trying to install it causes a compilation failure with this error:

```console
Multiple ways to build the same target were specified for: /var/lib/esphome/.esphome/build/m5stack-atom-echo-1/.pioenvs/m5stack-atom-echo-1/adc.o  (from ['/var/lib/private/esphome/.platformio/packages/framework-espidf/components/driver/adc.c'] and from ['/var/lib/private/esphome/.platformio/packages/framework-espidf/components/driver/esp32/adc.c'])
File "/var/lib/esphome/.platformio/platforms/espressif32/builder/frameworks/espidf.py", line 684, in compile_source_files
```

### Steps To Reproduce
1. Set up ESPHome with this config and a reverse proxy for https
```nix
{
  services.esphome = {
    enable = true;
    address = "100.64.0.10";
    port = 6052;
  };
}
```
2. Get the yaml config for my device from here: https://github.com/esphome/wake-word-voice-assistants
3. Connect the device to the server using a USB cable
4. Click on install and wait for error to show up

### Expected behavior
I expect the firmware to be compiled.

### Additional context
Because of `DynamicUsers`, all of the `esphome` user's files are placed in `/var/lib/private/esphome` which gets symlinked to `/var/lib/esphome` ([source](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#RuntimeDirectory=)). This apparently causes issues with ESPHome and platformio as seen here: https://github.com/platformio/platform-espressif32/issues/515.

I managed to work around this and get it to work by doing this:
```nix
{config, lib, ...}: {
  systemd.services.esphome = let
    inherit (lib) mkForce;

    cfg = config.services.esphome;
    stateDir = "/var/lib/private/esphome";
    esphomeParams =
      if cfg.enableUnixSocket
      then "--socket /run/esphome/esphome.sock"
      else "--address ${cfg.address} --port ${toString cfg.port}";
  in {
    environment.PLATFORMIO_CORE_DIR = mkForce "/var/lib/private/esphome/.platformio";

    serviceConfig = {
      ExecStart = mkForce "${cfg.package}/bin/esphome dashboard ${esphomeParams} ${stateDir}";
      WorkingDirectory = mkForce stateDir;
    };
  };
}
```

I don't know if this is the proper way to get this to work which is why I didn't do a PR.

### Notify maintainers
@oddlama
@megheaiulian
@Stunkymonkey
@rhoriguchi

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.48, NixOS, 24.11 (Vicuna), 24.11.20240831.12228ff`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.4`
 - nixpkgs: `/nix/store/bd4fmzws6n5542khxbifbkr6nrygi232-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/339557
