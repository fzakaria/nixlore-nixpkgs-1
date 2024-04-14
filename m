From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux kernel: prefer zstd where possible
Date: Sun, 14 Apr 2024 09:40:40 +0000
Message-ID: <302300.rc1564592567@nixpkgs.nixlore.dev>
In-Reply-To: <302300.rc1563965565@nixpkgs.nixlore.dev>
References: <302300@nixpkgs.nixlore.dev> <302300.rc1563965565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302300#discussion_r1564592567
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -40,10 +40,14 @@ rec {
> [...]
> +        ${pkgs.stdenv.cc.libc}/lib/libpthread.so.* \
> +        ${pkgs.zstd.out}/lib/libzstd.so.* \
> +        ${pkgs.xz.out}/lib/liblzma.so.* \
>          $out/lib
>  
>        # Copy BusyBox.
>        cp -pd ${pkgs.busybox}/bin/* $out/bin
> +      cp -pd ${pkgs.kmod}/bin/* $out/bin

I think it's not that bad because it's only a build-time dependency in this code-path anyways and NixOS stage1 does kmod as well.
