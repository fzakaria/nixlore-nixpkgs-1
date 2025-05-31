From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Fix FreeBSD native stdenv again
Date: Sat, 31 May 2025 17:49:45 +0000
Message-ID: <389733.rc2118117149@nixpkgs.nixlore.dev>
In-Reply-To: <389733.patch.594993063bf2@nixpkgs.nixlore.dev>
References: <389733@nixpkgs.nixlore.dev> <389733.patch.594993063bf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389733#discussion_r2118117149
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/freebsd/linkBootstrap.sh b/pkgs/stdenv/freebsd/linkBootstrap.sh
> @@ -6,5 +6,9 @@ for path in $paths; do
>          exit 1
>      fi
>      mkdir -p $out/$(dirname $path)
> -    ln -s $src/$path $out/$path
> +    if [[ -d $src/$path ]]; then
> +        ln -s $src/$path $out/$path
> +    else
> +        cp -RL $src/$path $out/$path

Why do you need to copy? If this is required to prevent a dependency on the bootstrap tarball contents I'd prefer to fix it somewhere else
