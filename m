From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc: keep VERSION in header file
Date: Thu, 03 Apr 2025 18:06:28 +0000
Message-ID: <395689.rc2027509771@nixpkgs.nixlore.dev>
In-Reply-To: <395689.rc2027374917@nixpkgs.nixlore.dev>
References: <395689@nixpkgs.nixlore.dev> <395689.rc2027374917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395689#discussion_r2027509771
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jemalloc/default.nix b/pkgs/development/libraries/jemalloc/default.nix
> @@ -52,6 +52,10 @@ stdenv.mkDerivation rec {
>  
>    preConfigure =
>      ''
> +      # we don't have access to the git commit for GID here, see
> +      # https://github.com/NixOS/nixpkgs/issues/8567#issuecomment-2398540893
> +      GID=$(basename $out | cut -d '-' -f 1)
> +      echo "${version}-0-g$GID" > VERSION

> Also, if we’re going to use a fake commit hash, let’s just do `${version}-0-g0000000000000000000000000000000000000000` rather than confusing people with a real‐seeming hash that isn’t a Git object.

that works for me, updated!
