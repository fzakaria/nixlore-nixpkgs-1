From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox-sandbox-shell: replace pkgsStatic with useMusl
Date: Sun, 26 May 2024 12:49:35 +0000
Message-ID: <314845.rc1615186022@nixpkgs.nixlore.dev>
In-Reply-To: <314845.patch.11472f0d1b10@nixpkgs.nixlore.dev>
References: <314845@nixpkgs.nixlore.dev> <314845.patch.11472f0d1b10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314845#discussion_r1615186022
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26891,12 +26891,8 @@ with pkgs;
>    bridge-utils = callPackage ../os-specific/linux/bridge-utils { };
>  
>    busybox = callPackage ../os-specific/linux/busybox { };
> -  busybox-sandbox-shell = callPackage ../os-specific/linux/busybox/sandbox-shell.nix {
> -    # musl roadmap has RISC-V support projected for 1.1.20
> -    busybox = if !stdenv.hostPlatform.isRiscV && !stdenv.hostPlatform.isLoongArch64 && stdenv.hostPlatform.libc != "bionic"
> -              then pkgsStatic.busybox
> -              else busybox;

`riscv` seems to work fine now. `loongarch64` and `bionic` are excluded by `isGnu` and `lib.meta.availableOn`.
