From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xarchiver: build with strictDeps=true
Date: Sat, 31 May 2025 11:20:28 +0000
Message-ID: <406599.rc2117725334@nixpkgs.nixlore.dev>
In-Reply-To: <406599.patch.586abb0c0703@nixpkgs.nixlore.dev>
References: <406599@nixpkgs.nixlore.dev> <406599.patch.586abb0c0703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406599#discussion_r2117725334
X-GitHub-Login: ethancedwards8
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

May be able to use patchShebang here?
