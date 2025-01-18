From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ld64: 951.9 -> 954.16
Date: Sat, 18 Jan 2025 23:56:12 +0000
Message-ID: <369988.rc1921283877@nixpkgs.nixlore.dev>
In-Reply-To: <369988.rc1919170461@nixpkgs.nixlore.dev>
References: <369988@nixpkgs.nixlore.dev> <369988.rc1919170461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369988#discussion_r1921283877
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ld64/package.nix b/pkgs/by-name/ld/ld64/package.nix
> @@ -84,84 +49,90 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      Symbol.h
> +      Version.h
> +      Version.inc.in
> +      tapi.h
> +    )
> +    for header in "''${tapiHeaders[@]}"; do
> +      cp ${libtapisrc}/include/tapi/$header subprojects/libtapi/tapi/$header
> +    done

Alright. I personally think it would be simpler to just copy over the whole tree, but I don’t object to the way it’s done now. (I would probably have just `git subtree`d the entirety of `libtapi` into the repository too, anyway, so…)

FWIW I would also be fine with pinning an exact `libtapi` commit in the file.
