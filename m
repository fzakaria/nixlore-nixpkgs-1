From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable CONFIG_BLK_DEV_ZONED
Date: Thu, 29 Feb 2024 20:40:35 +0000
Message-ID: <292298.c1971922370@nixpkgs.nixlore.dev>
In-Reply-To: <292298@nixpkgs.nixlore.dev>
References: <292298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292298#issuecomment-1971922370
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested building various kernel versions using script:
```bash
#!/usr/bin/env bash
# This list is from tab-completion of `linuxPackages<tab>` in `nix repl`.
attrs=(
    # linuxPackages_4_14
    linuxPackages_4_19
    linuxPackages
    linuxPackages_latest
    linuxPackages_testing
    linuxPackages_6_7
    linuxPackages_6_7_hardened
    linuxPackages_xanmod
    linuxPackages_zen

    linuxPackages_4_19_hardened
    linuxPackages_4_9
    linuxPackages_5_10
    linuxPackages_5_10_hardened
    linuxPackages_5_15
    linuxPackages_5_15_hardened
    linuxPackages_5_18
    linuxPackages_5_19
    linuxPackages_5_4
    linuxPackages_5_4_hardened
    linuxPackages_6_0
    linuxPackages_6_1
    linuxPackages_6_1_hardened
    linuxPackages_6_2
    linuxPackages_6_3
    linuxPackages_6_4
    linuxPackages_6_5
    linuxPackages_6_6
    linuxPackages_6_6_hardened
    linuxPackages-libre
    linuxPackages-rt
    linuxPackages-rt_latest
    linuxPackages_custom
    linuxPackages_custom_tinyconfig_kernel
    linuxPackages_hardened
    linuxPackages_latest-libre
    linuxPackages_latest_hardened
    linuxPackages_latest_xen_dom0
    linuxPackages_latest_xen_dom0_hardened
    linuxPackages_lqx
    linuxPackages_rpi0
    linuxPackages_rpi02w
    linuxPackages_rpi1
    linuxPackages_rpi2
    linuxPackages_rpi3
    linuxPackages_rpi4
    linuxPackages_rt_5_10
    linuxPackages_rt_5_15
    linuxPackages_rt_5_4
    linuxPackages_rt_6_1
    linuxPackages_testing_bcachefs
    linuxPackages_xanmod_latest
    linuxPackages_xanmod_stable
    linuxPackages_xen_dom0
    linuxPackages_xen_dom0_hardened
)

for attr in "${attrs[@]}"; do
    echo ">> $attr"
    nix build -f . "$attr".kernel -o "result-kernel-$attr"
done
```
Seems all attributes that evaluate build fine.

Output
```
>> linuxPackages_4_19
>> linuxPackages
>> linuxPackages_latest
>> linuxPackages_testing
>> linuxPackages_6_7
>> linuxPackages_6_7_hardened
>> linuxPackages_xanmod
>> linuxPackages_zen
>> linuxPackages_4_19_hardened
>> linuxPackages_4_9
error:
       … while evaluating a branch condition

         at /home/oxa/repo/fork/nixpkgs/pkgs/top-level/aliases.nix:33:5:

           32|   removeDistribute = alias: with lib;
           33|     if isDerivation alias then
             |     ^
           34|       dontDistribute alias

       … while evaluating a branch condition

         at /home/oxa/repo/fork/nixpkgs/pkgs/top-level/aliases.nix:26:5:

           25|   removeRecurseForDerivations = alias: with lib;
           26|     if alias.recurseForDerivations or false
             |     ^
           27|     then removeAttrs alias [ "recurseForDerivations" ]

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: linux 4.9 was removed because it will reach its end of life within 22.11
>> linuxPackages_5_10
>> linuxPackages_5_10_hardened
>> linuxPackages_5_15
>> linuxPackages_5_15_hardened
>> linuxPackages_5_18
error:
       … while evaluating a branch condition

         at /home/oxa/repo/fork/nixpkgs/pkgs/top-level/aliases.nix:33:5:

           32|   removeDistribute = alias: with lib;
           33|     if isDerivation alias then
             |     ^
           34|       dontDistribute alias

       … while evaluating a branch condition

         at /home/oxa/repo/fork/nixpkgs/pkgs/top-level/aliases.nix:26:5:

           25|   removeRecurseForDerivations = alias: with lib;
           26|     if alias.recurseForDerivations or false
             |     ^
           27|     then removeAttrs alias [ "recurseForDerivations" ]

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: linux 5.18 was removed because it reached its end of life upstream
>> linuxPackages_5_19
error:
       … while evaluating a branch condition

         at /home/oxa/repo/fork/nixpkgs/pkgs/top-level/aliases.nix:33:5:

           32|   removeDistribute = alias: with lib;
           33|     if isDerivation alias then
             |     ^
           34|       dontDistribute alias

       … while evaluating a branch condition

         at /home/oxa/repo/fork/nixpkgs/pkgs/top-level/aliases.nix:26:5:

           25|   removeRecurseForDerivations = alias: with lib;
           26|     if alias.recurseForDerivations or false
             |     ^
           27|     then removeAttrs alias [ "recurseForDerivations" ]

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: linux 5.19 was removed because it reached its end of life upstream
>> linuxPackages_5_4
>> linuxPackages_5_4_hardened
>> linuxPackages_6_0
error:
       … while evaluating a branch condition

         at /home/oxa/repo/fork/nixpkgs/pkgs/top-level/aliases.nix:33:5:

           32|   removeDistribute = alias: with lib;
           33|     if isDerivation alias then
             |     ^
           34|       dontDistribute alias

       … while evaluating a branch condition

         at /home/oxa/repo/fork/nixpkgs/pkgs/top-level/aliases.nix:26:5:

           25|   removeRecurseForDerivations = alias: with lib;
           26|     if alias.recurseForDerivations or false
             |     ^
           27|     then removeAttrs alias [ "recurseForDerivations" ]

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: linux 6.0 was removed because it reached its end of life upstream
>> linuxPackages_6_1
>> linuxPackages_6_1_hardened
>> linuxPackages_6_2
error:
       … while evaluating a branch condition

         at /home/oxa/repo/fork/nixpkgs/pkgs/top-level/aliases.nix:33:5:

           32|   removeDistribute = alias: with lib;
           33|     if isDerivation alias then
             |     ^
           34|       dontDistribute alias

       … while evaluating a branch condition

         at /home/oxa/repo/fork/nixpkgs/pkgs/top-level/aliases.nix:26:5:

           25|   removeRecurseForDerivations = alias: with lib;
           26|     if alias.recurseForDerivations or false
             |     ^
           27|     then removeAttrs alias [ "recurseForDerivations" ]

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: linux 6.2 was removed because it reached its end of life upstream
>> linuxPackages_6_3
error:
       … while evaluating a branch condition

         at /home/oxa/repo/fork/nixpkgs/pkgs/top-level/aliases.nix:33:5:

           32|   removeDistribute = alias: with lib;
           33|     if isDerivation alias then
             |     ^
           34|       dontDistribute alias

       … while evaluating a branch condition

         at /home/oxa/repo/fork/nixpkgs/pkgs/top-level/aliases.nix:26:5:

           25|   removeRecurseForDerivations = alias: with lib;
           26|     if alias.recurseForDerivations or false
             |     ^
           27|     then removeAttrs alias [ "recurseForDerivations" ]

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: linux 6.3 was removed because it reached its end of life upstream
>> linuxPackages_6_4
error:
       … while evaluating a branch condition

         at /home/oxa/repo/fork/nixpkgs/pkgs/top-level/aliases.nix:33:5:

           32|   removeDistribute = alias: with lib;
           33|     if isDerivation alias then
             |     ^
           34|       dontDistribute alias

       … while evaluating a branch condition

         at /home/oxa/repo/fork/nixpkgs/pkgs/top-level/aliases.nix:26:5:

           25|   removeRecurseForDerivations = alias: with lib;
           26|     if alias.recurseForDerivations or false
             |     ^
           27|     then removeAttrs alias [ "recurseForDerivations" ]

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: linux 6.4 was removed because it reached its end of life upstream
>> linuxPackages_6_5
error:
       … while evaluating a branch condition

         at /home/oxa/repo/fork/nixpkgs/pkgs/top-level/aliases.nix:33:5:

           32|   removeDistribute = alias: with lib;
           33|     if isDerivation alias then
             |     ^
           34|       dontDistribute alias

       … while evaluating a branch condition

         at /home/oxa/repo/fork/nixpkgs/pkgs/top-level/aliases.nix:26:5:

           25|   removeRecurseForDerivations = alias: with lib;
           26|     if alias.recurseForDerivations or false
             |     ^
           27|     then removeAttrs alias [ "recurseForDerivations" ]

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: linux 6.5 was removed because it reached its end of life upstream
>> linuxPackages_6_6
>> linuxPackages_6_6_hardened
>> linuxPackages-libre
>> linuxPackages-rt
>> linuxPackages-rt_latest
>> linuxPackages_custom
error: cannot evaluate a function that has an argument without a value ('version')
       Nix attempted to evaluate a function as a top level expression; in
       this case it must have its arguments supplied either by default
       values, or passed explicitly with '--arg' or '--argstr'. See
       https://nixos.org/manual/nix/stable/language/constructs.html#functions.

       at /home/oxa/repo/fork/nixpkgs/pkgs/top-level/linux-kernels.nix:671:21:

          670|
          671|   customPackage = { version, src, modDirVersion ? lib.versions.pad 3 version, configfile, allowImportFromDerivation ? true }:
             |                     ^
          672|     recurseIntoAttrs (packagesFor (manualConfig {
>> linuxPackages_custom_tinyconfig_kernel
error: attribute 'kernel' in selection path 'linuxPackages_custom_tinyconfig_kernel.kernel' not found
>> linuxPackages_hardened
>> linuxPackages_latest-libre
>> linuxPackages_latest_hardened
error:
       … while evaluating a branch condition

         at /home/oxa/repo/fork/nixpkgs/pkgs/top-level/aliases.nix:33:5:

           32|   removeDistribute = alias: with lib;
           33|     if isDerivation alias then
             |     ^
           34|       dontDistribute alias

       … while evaluating a branch condition

         at /home/oxa/repo/fork/nixpkgs/pkgs/top-level/aliases.nix:26:5:

           25|   removeRecurseForDerivations = alias: with lib;
           26|     if alias.recurseForDerivations or false
             |     ^
           27|     then removeAttrs alias [ "recurseForDerivations" ]

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: The attribute `linuxPackages_hardened_latest' was dropped because the hardened patches
       frequently lag behind the upstream kernel. In some cases this meant that this attribute
       had to refer to an older kernel[1] because the latest hardened kernel was EOL and
       the latest supported kernel didn't have patches.

       If you want to use a hardened kernel, please check which kernel minors are supported
       and use a versioned attribute, e.g. `linuxPackages_5_10_hardened'.

       [1] for more context: https://github.com/NixOS/nixpkgs/pull/133587
>> linuxPackages_latest_xen_dom0
>> linuxPackages_latest_xen_dom0_hardened
error:
       … while evaluating a branch condition

         at /home/oxa/repo/fork/nixpkgs/pkgs/top-level/aliases.nix:33:5:

           32|   removeDistribute = alias: with lib;
           33|     if isDerivation alias then
             |     ^
           34|       dontDistribute alias

       … while evaluating a branch condition

         at /home/oxa/repo/fork/nixpkgs/pkgs/top-level/aliases.nix:26:5:

           25|   removeRecurseForDerivations = alias: with lib;
           26|     if alias.recurseForDerivations or false
             |     ^
           27|     then removeAttrs alias [ "recurseForDerivations" ]

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: The attribute `linuxPackages_hardened_latest' was dropped because the hardened patches
       frequently lag behind the upstream kernel. In some cases this meant that this attribute
       had to refer to an older kernel[1] because the latest hardened kernel was EOL and
       the latest supported kernel didn't have patches.

       If you want to use a hardened kernel, please check which kernel minors are supported
       and use a versioned attribute, e.g. `linuxPackages_5_10_hardened'.

       [1] for more context: https://github.com/NixOS/nixpkgs/pull/133587
>> linuxPackages_lqx
>> linuxPackages_rpi0
error:
       … in the condition of the assert statement

         at /home/oxa/repo/fork/nixpkgs/lib/customisation.nix:267:17:

          266|     in commonAttrs // {
          267|       drvPath = assert condition; drv.drvPath;
             |                 ^
          268|       outPath = assert condition; drv.outPath;

       … while calling the 'seq' builtin

         at /home/oxa/repo/fork/nixpkgs/lib/customisation.nix:58:32:

           57|       newDrv = derivation (drv.drvAttrs // (f drv));
           58|     in flip (extendDerivation (seq drv.drvPath true)) newDrv (
             |                                ^
           59|       { meta = drv.meta or {};

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: Package ‘linux-6.1.63-stable_20231123’ in /home/oxa/repo/fork/nixpkgs/pkgs/os-specific/linux/kernel/linux-rpi.nix:9 is not available on the requested hostPlatform:
         hostPlatform.config = "x86_64-unknown-linux-gnu"
         package.meta.platforms = [
           "armv7a-darwin"
           "armv5tel-linux"
           "armv6l-linux"
           "armv7a-linux"
           "armv7l-linux"
           "armv6l-netbsd"
           "armv7a-netbsd"
           "armv7l-netbsd"
           "arm-none"
           "armv6l-none"
         ]
         package.meta.badPlatforms = [ ]
       , refusing to evaluate.

       a) To temporarily allow packages that are unsupported for this system, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnsupportedSystem = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnsupportedSystem = true; }
       to ~/.config/nixpkgs/config.nix.
>> linuxPackages_rpi02w
error:
       … in the condition of the assert statement

         at /home/oxa/repo/fork/nixpkgs/lib/customisation.nix:267:17:

          266|     in commonAttrs // {
          267|       drvPath = assert condition; drv.drvPath;
             |                 ^
          268|       outPath = assert condition; drv.outPath;

       … while calling the 'seq' builtin

         at /home/oxa/repo/fork/nixpkgs/lib/customisation.nix:58:32:

           57|       newDrv = derivation (drv.drvAttrs // (f drv));
           58|     in flip (extendDerivation (seq drv.drvPath true)) newDrv (
             |                                ^
           59|       { meta = drv.meta or {};

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: Package ‘linux-6.1.63-stable_20231123’ in /home/oxa/repo/fork/nixpkgs/pkgs/os-specific/linux/kernel/linux-rpi.nix:9 is not available on the requested hostPlatform:
         hostPlatform.config = "x86_64-unknown-linux-gnu"
         package.meta.platforms = [
           "armv7a-darwin"
           "armv5tel-linux"
           "armv6l-linux"
           "armv7a-linux"
           "armv7l-linux"
           "armv6l-netbsd"
           "armv7a-netbsd"
           "armv7l-netbsd"
           "arm-none"
           "armv6l-none"
           "aarch64-darwin"
           "aarch64-genode"
           "aarch64-linux"
           "aarch64-netbsd"
           "aarch64_be-none"
           "aarch64-none"
         ]
         package.meta.badPlatforms = [ ]
       , refusing to evaluate.

       a) To temporarily allow packages that are unsupported for this system, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnsupportedSystem = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnsupportedSystem = true; }
       to ~/.config/nixpkgs/config.nix.
>> linuxPackages_rpi1
error:
       … in the condition of the assert statement

         at /home/oxa/repo/fork/nixpkgs/lib/customisation.nix:267:17:

          266|     in commonAttrs // {
          267|       drvPath = assert condition; drv.drvPath;
             |                 ^
          268|       outPath = assert condition; drv.outPath;

       … while calling the 'seq' builtin

         at /home/oxa/repo/fork/nixpkgs/lib/customisation.nix:58:32:

           57|       newDrv = derivation (drv.drvAttrs // (f drv));
           58|     in flip (extendDerivation (seq drv.drvPath true)) newDrv (
             |                                ^
           59|       { meta = drv.meta or {};

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: Package ‘linux-6.1.63-stable_20231123’ in /home/oxa/repo/fork/nixpkgs/pkgs/os-specific/linux/kernel/linux-rpi.nix:9 is not available on the requested hostPlatform:
         hostPlatform.config = "x86_64-unknown-linux-gnu"
         package.meta.platforms = [
           "armv7a-darwin"
           "armv5tel-linux"
           "armv6l-linux"
           "armv7a-linux"
           "armv7l-linux"
           "armv6l-netbsd"
           "armv7a-netbsd"
           "armv7l-netbsd"
           "arm-none"
           "armv6l-none"
         ]
         package.meta.badPlatforms = [ ]
       , refusing to evaluate.

       a) To temporarily allow packages that are unsupported for this system, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnsupportedSystem = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnsupportedSystem = true; }
       to ~/.config/nixpkgs/config.nix.
>> linuxPackages_rpi2
error:
       … in the condition of the assert statement

         at /home/oxa/repo/fork/nixpkgs/lib/customisation.nix:267:17:

          266|     in commonAttrs // {
          267|       drvPath = assert condition; drv.drvPath;
             |                 ^
          268|       outPath = assert condition; drv.outPath;

       … while calling the 'seq' builtin

         at /home/oxa/repo/fork/nixpkgs/lib/customisation.nix:58:32:

           57|       newDrv = derivation (drv.drvAttrs // (f drv));
           58|     in flip (extendDerivation (seq drv.drvPath true)) newDrv (
             |                                ^
           59|       { meta = drv.meta or {};

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: Package ‘linux-6.1.63-stable_20231123’ in /home/oxa/repo/fork/nixpkgs/pkgs/os-specific/linux/kernel/linux-rpi.nix:9 is not available on the requested hostPlatform:
         hostPlatform.config = "x86_64-unknown-linux-gnu"
         package.meta.platforms = [
           "armv7a-darwin"
           "armv5tel-linux"
           "armv6l-linux"
           "armv7a-linux"
           "armv7l-linux"
           "armv6l-netbsd"
           "armv7a-netbsd"
           "armv7l-netbsd"
           "arm-none"
           "armv6l-none"
         ]
         package.meta.badPlatforms = [ ]
       , refusing to evaluate.

       a) To temporarily allow packages that are unsupported for this system, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnsupportedSystem = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnsupportedSystem = true; }
       to ~/.config/nixpkgs/config.nix.
>> linuxPackages_rpi3
error:
       … in the condition of the assert statement

         at /home/oxa/repo/fork/nixpkgs/lib/customisation.nix:267:17:

          266|     in commonAttrs // {
          267|       drvPath = assert condition; drv.drvPath;
             |                 ^
          268|       outPath = assert condition; drv.outPath;

       … while calling the 'seq' builtin

         at /home/oxa/repo/fork/nixpkgs/lib/customisation.nix:58:32:

           57|       newDrv = derivation (drv.drvAttrs // (f drv));
           58|     in flip (extendDerivation (seq drv.drvPath true)) newDrv (
             |                                ^
           59|       { meta = drv.meta or {};

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: Package ‘linux-6.1.63-stable_20231123’ in /home/oxa/repo/fork/nixpkgs/pkgs/os-specific/linux/kernel/linux-rpi.nix:9 is not available on the requested hostPlatform:
         hostPlatform.config = "x86_64-unknown-linux-gnu"
         package.meta.platforms = [
           "armv7a-darwin"
           "armv5tel-linux"
           "armv6l-linux"
           "armv7a-linux"
           "armv7l-linux"
           "armv6l-netbsd"
           "armv7a-netbsd"
           "armv7l-netbsd"
           "arm-none"
           "armv6l-none"
           "aarch64-darwin"
           "aarch64-genode"
           "aarch64-linux"
           "aarch64-netbsd"
           "aarch64_be-none"
           "aarch64-none"
         ]
         package.meta.badPlatforms = [ ]
       , refusing to evaluate.

       a) To temporarily allow packages that are unsupported for this system, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnsupportedSystem = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnsupportedSystem = true; }
       to ~/.config/nixpkgs/config.nix.
>> linuxPackages_rpi4
error:
       … in the condition of the assert statement

         at /home/oxa/repo/fork/nixpkgs/lib/customisation.nix:267:17:

          266|     in commonAttrs // {
          267|       drvPath = assert condition; drv.drvPath;
             |                 ^
          268|       outPath = assert condition; drv.outPath;

       … while calling the 'seq' builtin

         at /home/oxa/repo/fork/nixpkgs/lib/customisation.nix:58:32:

           57|       newDrv = derivation (drv.drvAttrs // (f drv));
           58|     in flip (extendDerivation (seq drv.drvPath true)) newDrv (
             |                                ^
           59|       { meta = drv.meta or {};

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: Package ‘linux-6.1.63-stable_20231123’ in /home/oxa/repo/fork/nixpkgs/pkgs/os-specific/linux/kernel/linux-rpi.nix:9 is not available on the requested hostPlatform:
         hostPlatform.config = "x86_64-unknown-linux-gnu"
         package.meta.platforms = [
           "armv7a-darwin"
           "armv5tel-linux"
           "armv6l-linux"
           "armv7a-linux"
           "armv7l-linux"
           "armv6l-netbsd"
           "armv7a-netbsd"
           "armv7l-netbsd"
           "arm-none"
           "armv6l-none"
           "aarch64-darwin"
           "aarch64-genode"
           "aarch64-linux"
           "aarch64-netbsd"
           "aarch64_be-none"
           "aarch64-none"
         ]
         package.meta.badPlatforms = [ ]
       , refusing to evaluate.

       a) To temporarily allow packages that are unsupported for this system, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnsupportedSystem = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnsupportedSystem = true; }
       to ~/.config/nixpkgs/config.nix.
>> linuxPackages_rt_5_10
>> linuxPackages_rt_5_15
>> linuxPackages_rt_5_4
>> linuxPackages_rt_6_1
>> linuxPackages_testing_bcachefs
error:
       … while evaluating a branch condition

         at /home/oxa/repo/fork/nixpkgs/pkgs/top-level/aliases.nix:33:5:

           32|   removeDistribute = alias: with lib;
           33|     if isDerivation alias then
             |     ^
           34|       dontDistribute alias

       … while evaluating a branch condition

         at /home/oxa/repo/fork/nixpkgs/pkgs/top-level/aliases.nix:26:5:

           25|   removeRecurseForDerivations = alias: with lib;
           26|     if alias.recurseForDerivations or false
             |     ^
           27|     then removeAttrs alias [ "recurseForDerivations" ]

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: 'linuxPackages_testing_bcachefs' has been removed, please use 'linuxPackages_latest', any kernel version at least 6.7, or any other linux kernel with bcachefs support
>> linuxPackages_xanmod_latest
>> linuxPackages_xanmod_stable
>> linuxPackages_xen_dom0
>> linuxPackages_xen_dom0_hardened

```
