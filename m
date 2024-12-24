From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fish: 3.7.1 -> 4.0
Date: Tue, 24 Dec 2024 08:57:17 +0000
Message-ID: <367229.rc1896560347@nixpkgs.nixlore.dev>
In-Reply-To: <367229.rc1896535375@nixpkgs.nixlore.dev>
References: <367229@nixpkgs.nixlore.dev> <367229.rc1896535375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367229#discussion_r1896560347
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
> @@ -141,9 +148,9 @@ let
> [...]
>  
> -  fish = stdenv.mkDerivation rec {
> +  fish = stdenv.mkDerivation (finalAttrs: {
>      pname = "fish";
> -    version = "3.7.1";
> +    version = "4.0b1";
>  
>      src = fetchurl {

Did you read the comment just below, telling you why FFGH isn't used but instead the release tarball is fetched manually?

Though as this is a major release, we should verify if this difference still exists between source code from the repo and released source code.
