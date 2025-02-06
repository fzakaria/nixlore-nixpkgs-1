From: "RadxaYuntian" <RadxaYuntian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armTrustedFirmwareTools: 2.10.0 -> 2.12.0
Date: Thu, 06 Feb 2025 08:33:42 +0000
Message-ID: <373685.c2639153990@nixpkgs.nixlore.dev>
In-Reply-To: <373685@nixpkgs.nixlore.dev>
References: <373685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373685#issuecomment-2639153990
X-GitHub-Login: RadxaYuntian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on the previous mentioned commit, the following changes are needed: https://github.com/RadxaYuntian/nixpkgs/commit/960b2f6d055a21f0d11f5d124e4a38a5f7ed5df7

`LDFLAGS` is removed as it causes build failure with `aarch64-ld-id` defined.

I'm able to `nix-build test.nix` the following file:

```nix
let
  pkgs = import ./. { };
  inherit (pkgs) lib;
in

pkgs.linkFarm "atf-all" (
  lib.mapAttrsToList
    (name: pkg: {
      inherit name;
      path = pkg;
    })
    (
      lib.mapAttrs
        (
          name: pkg:
          let
            inherit (pkg.meta) platforms;
          in
          if builtins.elem "x86_64-linux" platforms then
            pkgs.${name}
          else if builtins.elem "aarch64-linux" platforms then
            pkgs.pkgsCross.aarch64-multiplatform.${name}
          else if builtins.elem "armv7l-linux" platforms then
            pkgs.pkgsCross.armv7l-hf-multiplatform.${name}
          else if builtins.elem "riscv64-linux" platforms then
            pkgs.pkgsCross.riscv64.${name}
          else if builtins.elem "armv6l-linux" platforms then
            pkgs.pkgsCross.raspberryPi.${name}
          else if builtins.elem "armv5tel-linux" platforms then
            pkgs.pkgsCross.sheevaplug.${name}
          else
            builtins.throw "don't know how to build ${name} on platforms ${toString platforms}"
        )
        (
          lib.filterAttrs (
            name: _:
            (builtins.match "^armTrustedFirmware.*" name != null)
            && (! builtins.elem name [
              "armTrustedFirmwareTools" # did not define extraMeta.platforms
            ])
          ) pkgs
        ) // { armTrustedFirmwareTools = pkgs.armTrustedFirmwareTools; }
    )
)
```

This correctly built all 8 A-TFs & the tool:
```
nixpkgs on  patch-5 [!?] 
at 17:01:12 ❯ ls result
armTrustedFirmwareAllwinner      armTrustedFirmwareQemu    armTrustedFirmwareRK3588
armTrustedFirmwareAllwinnerH6    armTrustedFirmwareRK3328  armTrustedFirmwareS905
armTrustedFirmwareAllwinnerH616  armTrustedFirmwareRK3399  armTrustedFirmwareTools
```

@thefossguy Please verify if the build output is working.

Update: add `armTrustedFirmwareTools` build to `test.nix`
