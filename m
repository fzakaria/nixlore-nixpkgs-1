From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imake: Fix missing preInstall code
Date: Wed, 18 Jun 2025 14:29:34 +0000
Message-ID: <417819.rc2154764837@nixpkgs.nixlore.dev>
In-Reply-To: <417819.rc2154664818@nixpkgs.nixlore.dev>
References: <417819@nixpkgs.nixlore.dev> <417819.rc2154664818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417819#discussion_r2154764837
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
> +    #touch $out/lib/X11/config/host.def # !!! hack
> +    #touch $out/lib/X11/config/date.def # !!! hack

From https://github.com/NixOS/nixpkgs/commit/91e0b058af38c93a9267f8a82fa296e1af6fb336. It it hasn't come up again in the last 19 years, then it's prolly fine to drop this, sure.
