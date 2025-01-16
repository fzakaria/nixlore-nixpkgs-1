From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ld64: 951.9 -> 954.16
Date: Thu, 16 Jan 2025 21:33:02 +0000
Message-ID: <369988.rc1919234905@nixpkgs.nixlore.dev>
In-Reply-To: <369988.rc1919170461@nixpkgs.nixlore.dev>
References: <369988@nixpkgs.nixlore.dev> <369988.rc1919170461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369988#discussion_r1919234905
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

Fair enough, but just `cp`ing the whole tree would be simpler and have very little cost, right?
