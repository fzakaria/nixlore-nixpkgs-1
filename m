From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox-static: init
Date: Sat, 14 Sep 2024 10:06:25 +0000
Message-ID: <341780.rc1759709794@nixpkgs.nixlore.dev>
In-Reply-To: <341780.patch.e1fe3dc1d39a@nixpkgs.nixlore.dev>
References: <341780@nixpkgs.nixlore.dev> <341780.patch.e1fe3dc1d39a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341780#discussion_r1759709794
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26041,12 +26041,8 @@ with pkgs;
> [...]
> -  busybox-sandbox-shell = callPackage ../os-specific/linux/busybox/sandbox-shell.nix {
> -    # musl roadmap has RISC-V support projected for 1.1.20
> -    busybox = if !stdenv.hostPlatform.isRiscV && !stdenv.hostPlatform.isLoongArch64 && stdenv.hostPlatform.libc != "bionic"
> -              then pkgsStatic.busybox
> -              else busybox;
> -  };
> +  busybox-static = busybox.override { enableStatic = true; };
> +  busybox-sandbox-shell = callPackage ../os-specific/linux/busybox/sandbox-shell.nix { };

Busybox is used by `nix` inside its sandbox for `/bin/sh`, which needs to be self-standing. So I'm pretty sure this *needs* to be built with `useMusl` otherwise it leaves references to other `/nix/store` paths.
