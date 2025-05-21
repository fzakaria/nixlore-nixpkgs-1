From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocksndiamonds: unbreak cross; modernize
Date: Wed, 21 May 2025 16:39:15 +0000
Message-ID: <403281.rc2100738160@nixpkgs.nixlore.dev>
In-Reply-To: <403281.patch.3f8ae669c9fb@nixpkgs.nixlore.dev>
References: <403281@nixpkgs.nixlore.dev> <403281.patch.3f8ae669c9fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403281#discussion_r2100738160
X-GitHub-Login: ethancedwards8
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

use of pname like this is discouraged. May as well get rid of it while we're at it
