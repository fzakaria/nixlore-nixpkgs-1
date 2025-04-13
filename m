From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vegur: fix URLs
Date: Sun, 13 Apr 2025 04:01:12 +0000
Message-ID: <384162.rc2040886421@nixpkgs.nixlore.dev>
In-Reply-To: <384162.rc1966802146@nixpkgs.nixlore.dev>
References: <384162@nixpkgs.nixlore.dev> <384162.rc1966802146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384162#discussion_r2040886421
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vegur/package.nix b/pkgs/by-name/ve/vegur/package.nix
> @@ -5,15 +5,21 @@
> [...]
> +stdenvNoCC.mkDerivation (finalAttrs: {
>    pname = "vegur";
>    version = "${majorVersion}.${minorVersion}";
>  
>    src = fetchzip {
> -    url = "https://dotcolon.net/download/fonts/vegur_${majorVersion}${minorVersion}.zip";
> +    url = "https://dotcolon.net/files/fonts/vegur_${
> +      replaceStrings [ "." ] [ "" ] finalAttrs.version

Good idea. Updated with suggestion.
