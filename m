From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.openusd: fix build
Date: Sun, 03 Nov 2024 22:02:29 +0000
Message-ID: <351902.rc1827076072@nixpkgs.nixlore.dev>
In-Reply-To: <351902.rc1827042323@nixpkgs.nixlore.dev>
References: <351902@nixpkgs.nixlore.dev> <351902.rc1827042323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351902#discussion_r1827076072
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openusd/default.nix b/pkgs/development/python-modules/openusd/default.nix
> @@ -65,13 +66,11 @@ buildPythonPackage rec {
> [...]
> -  format = "other";
> -
>    patches = [
>      (fetchpatch {
>        name = "port-to-embree-4.patch";
> -      url = "https://github.com/PixarAnimationStudios/OpenUSD/pull/2266/commits/4b6c23d459c602fdac5e0ebc9b7722cbd5475e86.patch";
> -      hash = "sha256-yjqdGAVqfEsOX1W/tG6c+GgQLYya5U9xgUe/sNIuDbw=";
> +      url = "https://github.com/PixarAnimationStudios/OpenUSD/pull/2266/commits/c8fec1342e05dca98a1afd4ea93c7a5f0b41e25b.patch";

Without full_index, GitHub may change the length of the short hashes in the patch at any time if they become ambiguous. If/when this happens, the hash then mismatches, which leads to confusion and suspicion.
