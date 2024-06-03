From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qemu: add user space emulator only variant
Date: Mon, 03 Jun 2024 14:55:36 +0000
Message-ID: <314998.rc1624605823@nixpkgs.nixlore.dev>
In-Reply-To: <314998.patch.451812fb8263@nixpkgs.nixlore.dev>
References: <314998@nixpkgs.nixlore.dev> <314998.patch.451812fb8263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314998#discussion_r1624605823
X-GitHub-Login: alyssais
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

What's a pkg-info file.  Do you mean pkg-config?  Can we fix that?
