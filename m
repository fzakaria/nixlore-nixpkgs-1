From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/initrd: add extraFirmwarePaths option
Date: Wed, 19 Mar 2025 14:37:12 +0000
Message-ID: <391166.rc2003501500@nixpkgs.nixlore.dev>
In-Reply-To: <391166.rc2002478099@nixpkgs.nixlore.dev>
References: <391166@nixpkgs.nixlore.dev> <391166.rc2002478099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391166#discussion_r2003501500
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/modules-closure.sh b/pkgs/build-support/kernel/modules-closure.sh
> @@ -87,6 +87,15 @@ for module in $(< ~-/closure); do
>      done || :
>  done
> 
> +for path in $extraFirmwarePaths; do
> +    mkdir -p $(dirname $out/lib/firmware/$path)
> +    for name in "$path" "$path.xz" "$path.zst" ""; do
> +        if cp -v --parents --no-preserve=mode lib/firmware/$name "$out" 2>/dev/null; then

It's pretty much a copy/paste of the `cp` commands in the same file. Interestingly `cp -v` doesn't print to stderr, so `2>/dev/null` doesn't wipe out the increased verbosity.
