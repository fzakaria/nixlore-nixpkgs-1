From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsof: 4.98.0 -> 4.99.0
Date: Mon, 20 Nov 2023 16:18:19 +0000
Message-ID: <268489.rc1399445941@nixpkgs.nixlore.dev>
In-Reply-To: <268489.patch.6b180463f7c9@nixpkgs.nixlore.dev>
References: <268489@nixpkgs.nixlore.dev> <268489.patch.6b180463f7c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268489#discussion_r1399445941
X-GitHub-Login: bjornfor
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

Use nukeReferences / nuke-refs instead of sed?
