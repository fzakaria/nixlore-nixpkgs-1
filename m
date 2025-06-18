From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imake: Fix missing preInstall code
Date: Wed, 18 Jun 2025 14:34:18 +0000
Message-ID: <417819.rc2154776546@nixpkgs.nixlore.dev>
In-Reply-To: <417819.rc2154665516@nixpkgs.nixlore.dev>
References: <417819@nixpkgs.nixlore.dev> <417819.rc2154665516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417819#discussion_r2154776546
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imake/package.nix b/pkgs/by-name/im/imake/package.nix
> @@ -55,9 +55,15 @@ stdenv.mkDerivation (finalAttrs: {
>      }\"'";
>    };
>  
> +  preInstall = ''
> +    mkdir -p $out/lib/X11/config
> +    ln -s ${xorg-cf-files}/lib/X11/config/* $out/lib/X11/config

`xorg-cf-files` is *just* all the text files that we're linking here. I don't think copying instead of linking to "avoid the extra dependency" makes any sense here if you're having size concerns, and it obscures where these configs actually come from when you look at the resulting `imake` files.
