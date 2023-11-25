From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] edk2/OVMF: various fixes (cross), features (RISC-V), security updates (2023-11)
Date: Sat, 25 Nov 2023 23:45:34 +0000
Message-ID: <269877.rc1405264151@nixpkgs.nixlore.dev>
In-Reply-To: <269877.patch.b0eed3a0ac4c@nixpkgs.nixlore.dev>
References: <269877@nixpkgs.nixlore.dev> <269877.patch.b0eed3a0ac4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269877#discussion_r1405264151
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/OVMF/default.nix b/pkgs/applications/virtualization/OVMF/default.nix
> @@ -105,5 +118,6 @@ edk2.mkDerivation projectDscPath (finalAttrs: {
>      license = lib.licenses.bsd2;
>      inherit (edk2.meta) platforms;
>      maintainers = with lib.maintainers; [ adamcstephens raitobezarius ];
> +    broken = stdenv.isDarwin;

I was curious, so here's what aarch64-darwin fails on. Could be from the toolchain upgrade, but I'm fine breaking darwin until someone complains or cares.

```
       > build.py...
       >  : error F000: CC_PATH doesn't exist in CLANGPDB ToolChain and AARCH64 Arch.
       >        [/private/tmp/nix-build-OVMF-202311.drv-0/edk2-unvendored-src/MdeModulePkg/Universal/PCD/Dxe/Pcd.inf]
       >
```
