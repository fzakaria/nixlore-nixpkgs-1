From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xarchiver: build with strictDeps=true
Date: Sun, 01 Jun 2025 00:51:08 +0000
Message-ID: <406599.rc2118515977@nixpkgs.nixlore.dev>
In-Reply-To: <406599.rc2117725334@nixpkgs.nixlore.dev>
References: <406599@nixpkgs.nixlore.dev> <406599.rc2117725334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406599#discussion_r2118515977
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xarchiver/package.nix b/pkgs/by-name/xa/xarchiver/package.nix
> @@ -32,15 +32,20 @@ stdenv.mkDerivation rec {
> [...]
>    buildInputs = [
>      gtk3
> -    libxslt
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace xarchiver.tap \
> +      --replace-fail '#!/bin/sh' '#!${stdenv.shell}'

done. stdenv.mkDerivation invokes `patchShebangs` by default; all that was needed is to place `bash` in `buildInputs` so that it can find a suitable `bin/sh` to patch with.
