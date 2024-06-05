From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qemu: add user space emulator only variant
Date: Wed, 05 Jun 2024 12:55:47 +0000
Message-ID: <314998.rc1627706356@nixpkgs.nixlore.dev>
In-Reply-To: <314998.rc1624605823@nixpkgs.nixlore.dev>
References: <314998@nixpkgs.nixlore.dev> <314998.rc1624605823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314998#discussion_r1627706356
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -136,7 +142,13 @@ stdenv.mkDerivation (finalAttrs: {
>        revert = true;
>      })
>    ]
> -  ++ lib.optional nixosTestRunner ./force-uid0-on-9p.patch;
> +  ++ lib.optional nixosTestRunner ./force-uid0-on-9p.patch
> +
> +  ## FIXME: libaio does not provide a pkg-info file;

Probably pkg-info, yes. Fixing might be hard, but it turns out libaio is only(?) used for block drive emulation, and thus not necessary for qemu-user. Conditionally disabled libaio, the patch is gone.

(Looking into this a bit, libaio is a plain Makefile build, and it doesn't have a maintainer. Not difficult to add a pkg-config, but not pretty either. On the other hand side, qemu's meson build uses `find_library`, which doesn't seem to work with pkg-config files anyway(?).)
