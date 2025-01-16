From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ld64: 951.9 -> 954.16
Date: Thu, 16 Jan 2025 22:05:34 +0000
Message-ID: <369988.rc1919301285@nixpkgs.nixlore.dev>
In-Reply-To: <369988.rc1919170461@nixpkgs.nixlore.dev>
References: <369988@nixpkgs.nixlore.dev> <369988.rc1919170461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369988#discussion_r1919301285
X-GitHub-Login: reckenrode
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

My preference would be not to drop the patch adding the vendored libtapi because copying tightly couples ld64 to version of libtapi in nixpkgs. If I can’t do that, I’d prefer to do what that patch is doing (adding these files).
