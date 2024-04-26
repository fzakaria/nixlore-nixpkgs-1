From: "cch000" <cch000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: extraStructuredConfig seems to be ignored when using linuxManualConfig
Date: Fri, 26 Apr 2024 17:08:19 +0000
Message-ID: <307014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307014
X-GitHub-Login: cch000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Defining kernelPatches in linuxManualConfig applies the patch but not extraStructuredConfig nor extraConfig

### Steps To Reproduce
Steps to reproduce the behavior:
config:
```nix
custom = let
    baseKernel = pkgs.linux;
    suffix = "-bore";
  in (pkgs.linuxManualConfig {
    inherit (baseKernel) src;
    modDirVersion = "${baseKernel.modDirVersion}${suffix}";
    version = "${baseKernel.version}${suffix}";
    allowImportFromDerivation = true;

    # generated using modprobed-db and
    # make LSMOD=$HOME/.config/modprobed.db localmodconfig
    configfile = ./config;

    kernelPatches = [
      {
        name = "BORE CPU scheduler";
        patch = pkgs.fetchurl {
          url =
            "https://raw.githubusercontent.com"
            + "/firelzrd/bore-scheduler"
            + "/main/patches/stable"
            + "/linux-6.6-bore/0001-linux6.6.y-bore5.1.0.patch";
          hash = "sha256-iLydPGZZSkEQhSj6Ah0Xq0zf7YUPwcpyKt8t0BeHYz8=";
        };
      }
      {
        name = "Native CPU optimizations";
        patch = pkgs.fetchurl {
          url =
            "https://raw.githubusercontent.com"
            + "/graysky2/kernel_compiler_patch"
            + "/master/more-uarches-for-kernel-6.1.79-6.8-rc3.patch";
          hash = "sha256-Gjglt5BBPQmAbJohFfZ5vijkNM/MacAdwGm2NNHoAHo=";
        };
        extraStructuredConfig = with lib.kernel; {
          GENERIC_CPU = mkForce no;
          MZEN3 = mkForce yes;
        };
      }
    ];
  });
```
steps:
- build and reboot
- `cat /proc/config.gz | zgrep MZEN3` outputs CONFIG_MZEN3 is not set

### Expected behavior
Output should be: CONFIG_MZEN3=y

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers
@samueldr
@K900

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.28-bore, NixOS, 24.05 (Uakari), 24.05.20240425.7bb2ccd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/370qy3d3wg9zhbn5a3dcv6k1q1iigfh4-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/307014
