From: "angaz" <angaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: klipper-firmware-mcu build is broken
Date: Fri, 16 Aug 2024 18:19:03 +0000
Message-ID: <335176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335176
X-GitHub-Login: angaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Building the klipper-firmware-mcu package for ARM is broken. There appear to be missing dependencies.

Example output for an Octopus with STM32:
1. Configure AVR MCU
2. Build
3. ...
```
error: builder for '/nix/store/s7bwsk07zgfxzwlp5vsa785q69zb8xsm-klipper-firmware-mcu-0.12.0-unstable-2024-08-03.drv' failed with exit code 2;
       last 10 log lines:
       > /nix/store/asmz1gix53plyl7hk8i0d6kcm146pmwq-gcc-arm-embedded-13.2.rel1/bin/../lib/gcc/arm-none-eabi/13.2.1/../../../../arm-none-eabi/bin/ld: /build/source/src/spicmds.c:104:(.text.spidev_transfer+0x38): undefined referenceto `spi_software_transfer'
       > /nix/store/asmz1gix53plyl7hk8i0d6kcm146pmwq-gcc-arm-embedded-13.2.rel1/bin/../lib/gcc/arm-none-eabi/13.2.1/../../../../arm-none-eabi/bin/ld: out/src/i2ccmds.o: in function `command_i2c_write':
       > /build/source/src/i2ccmds.c:61:(.text.command_i2c_write+0x28): undefined reference to `i2c_software_write'
       > /nix/store/asmz1gix53plyl7hk8i0d6kcm146pmwq-gcc-arm-embedded-13.2.rel1/bin/../lib/gcc/arm-none-eabi/13.2.1/../../../../arm-none-eabi/bin/ld: out/src/i2ccmds.o: in function `command_i2c_read':
       > /build/source/src/i2ccmds.c:78:(.text.command_i2c_read+0x44): undefined reference to `i2c_software_read'
       > /nix/store/asmz1gix53plyl7hk8i0d6kcm146pmwq-gcc-arm-embedded-13.2.rel1/bin/../lib/gcc/arm-none-eabi/13.2.1/../../../../arm-none-eabi/bin/ld: out/src/i2ccmds.o: in function `command_i2c_modify_bits':
       > /build/source/src/i2ccmds.c:111:(.text.command_i2c_modify_bits+0xac): undefined reference to `i2c_software_write'
       > /nix/store/asmz1gix53plyl7hk8i0d6kcm146pmwq-gcc-arm-embedded-13.2.rel1/bin/../lib/gcc/arm-none-eabi/13.2.1/../../../../arm-none-eabi/bin/ld: /build/source/src/i2ccmds.c:101:(.text.command_i2c_modify_bits+0xc8): undefined reference to `i2c_software_read'
       > collect2: error: ld returned 1 exit status
       > make: *** [Makefile:73: out/klipper.elf] Error 1
       For full logs, run 'nix log /nix/store/s7bwsk07zgfxzwlp5vsa785q69zb8xsm-klipper-firmware-mcu-0.12.0-unstable-2024-08-03.drv'.
error: 1 dependencies of derivation '/nix/store/fyps054j2706vanwfm2x38n223d7k7f6-klipper-firmware-mcu-0.12.0-unstable-2024-08-03_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/a7wlva6kwkgm363vrm1l0aahxpr4mx6m-klipper-flash-mcu.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cpcxqsakg26gj6n68icxcrw90jfw0dz3-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/z5lkyq4cyhlfk4v3cr33q6ba7b0na779-nixos-system-voron2-24.11.20240814.c3aa7b8.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1lqk9nmfhws5pl80zhsr2xhzh52mrc3j-activatable-nixos-system-voron2-24.11.20240814.c3aa7b8.drv' failed to build
```

# Notify maintainers

@vtuan10

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/335176
