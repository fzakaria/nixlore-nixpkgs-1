From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] links2: fix darwin build
Date: Fri, 16 Feb 2024 16:04:48 +0000
Message-ID: <288767.rc1492687044@nixpkgs.nixlore.dev>
In-Reply-To: <288767.rc1491451666@nixpkgs.nixlore.dev>
References: <288767@nixpkgs.nixlore.dev> <288767.rc1491451666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288767#discussion_r1492687044
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/links2/default.nix b/pkgs/applications/networking/browsers/links2/default.nix
> @@ -1,23 +1,23 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
>    version = "2.29";
>    pname = "links2";
>  
>    src = fetchurl {
> -    url = "${meta.homepage}/download/links-${version}.tar.bz2";
> -    sha256 = "sha256-IqqWwLOOGm+PftnXpBZ6R/w3JGCXdZ72BZ7Pj56teZg=";
> +    url = "${finalAttrs.meta.homepage}/download/links-${finalAttrs.version}.tar.bz2";

> If meta.homepage gets changed in the future this will likely be forgotten

Note that if the domain changes in the future, the URL 100% needs changing, but there is a chance that the URL structure is the same, so I am not sure how this cleanup can _ever_ be useful.
