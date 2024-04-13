From: "aviallon" <aviallon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux kernel: prefer zstd where possible
Date: Sat, 13 Apr 2024 11:23:48 +0000
Message-ID: <302300.rc1563965565@nixpkgs.nixlore.dev>
In-Reply-To: <302300.patch.378177d2693b@nixpkgs.nixlore.dev>
References: <302300@nixpkgs.nixlore.dev> <302300.patch.378177d2693b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302300#discussion_r1563965565
X-GitHub-Login: aviallon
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

Ah, that's right, `busybox` doesn't support zstd modules in its `kmod`.
