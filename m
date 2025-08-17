From: "Noderyos" <Noderyos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrpp: 1.1.0 -> 1.2.1
Date: Sun, 17 Aug 2025 19:41:58 +0000
Message-ID: <420930.rc2280997132@nixpkgs.nixlore.dev>
In-Reply-To: <420930.rc2265577311@nixpkgs.nixlore.dev>
References: <420930@nixpkgs.nixlore.dev> <420930.rc2265577311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420930#discussion_r2280997132
X-GitHub-Login: Noderyos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdrpp/package.nix b/pkgs/by-name/sd/sdrpp/package.nix
> @@ -90,7 +91,7 @@ stdenv.mkDerivation rec {
>        --replace "codec2.h" "codec2/codec2.h"
>      # Since the __TIME_ and __DATE__ is canonicalized in the build,
>      # use our qualified version shown in the programs window title.
> -    substituteInPlace core/src/version.h --replace "1.1.0" "$version"
> +    substituteInPlace core/src/version.h --replace "1.1.0" "$version" # Upstream haven't updated their version number from 1.1.0

Hi, nix relies on hash to determine if the source code needs to be downloaded, if the source code is already present in nix store, then the derivation commit is changed but not the hash, it keeps the old version of the source code.
