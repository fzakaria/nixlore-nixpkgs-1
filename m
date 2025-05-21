From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocksndiamonds: unbreak cross; modernize
Date: Wed, 21 May 2025 17:27:09 +0000
Message-ID: <403281.rc2100818419@nixpkgs.nixlore.dev>
In-Reply-To: <403281.rc2100738160@nixpkgs.nixlore.dev>
References: <403281@nixpkgs.nixlore.dev> <403281.rc2100738160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403281#discussion_r2100818419
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rocksndiamonds/package.nix b/pkgs/by-name/ro/rocksndiamonds/package.nix
> @@ -3,35 +3,44 @@
> [...]
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "rocksndiamonds";
>    version = "4.4.0.4";
>  
>    src = fetchurl {
> -    url = "https://www.artsoft.org/RELEASES/linux/${pname}/${pname}-${version}-linux.tar.gz";
> +    url = "https://www.artsoft.org/RELEASES/linux/${finalAttrs.pname}/${finalAttrs.pname}-${finalAttrs.version}-linux.tar.gz";

Done
