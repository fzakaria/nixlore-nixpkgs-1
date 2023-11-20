From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsof: 4.98.0 -> 4.99.0
Date: Mon, 20 Nov 2023 17:46:02 +0000
Message-ID: <268489.rc1399545341@nixpkgs.nixlore.dev>
In-Reply-To: <268489.rc1399445941@nixpkgs.nixlore.dev>
References: <268489@nixpkgs.nixlore.dev> <268489.rc1399445941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268489#discussion_r1399545341
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/lsof/default.nix b/pkgs/development/tools/misc/lsof/default.nix
> @@ -37,6 +35,10 @@ stdenv.mkDerivation rec {
>      for filepath in $(find dialects/${dialect} -type f); do
>        sed -i "s,/usr/include,$LSOF_INCLUDE,g" $filepath
>      done
> +
> +    # Wipe out development-only flags from CFLAGS embedding
> +    make version.h
> +    sed -e "s|$NIX_STORE/[a-z0-9]\{32\}-|$NIX_STORE/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-|g" -i version.h

Good idea! I also noticed that initial version did not work as `version.h` gets rebuilt on each `make` run. Added a workaround for it to remove phony depend as `sed -i lib/dialects/*/Makefile -e 's/version.h:\s*FRC/version.h:/'`.
