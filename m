From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux kernel: prefer zstd where possible
Date: Sat, 13 Apr 2024 14:48:42 +0000
Message-ID: <302300.rc1564074867@nixpkgs.nixlore.dev>
In-Reply-To: <302300.rc1563969027@nixpkgs.nixlore.dev>
References: <302300@nixpkgs.nixlore.dev> <302300.rc1563969027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302300#discussion_r1564074867
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/modules-closure.sh b/pkgs/build-support/kernel/modules-closure.sh
> @@ -80,7 +80,7 @@ for module in $(< ~-/closure); do
>      # of its output.
>      modinfo -b $kernel --set-version "$version" -F firmware $module | grep -v '^name:' | while read -r i; do
>          echo "firmware for $module: $i"
> -        for name in "$i" "$i.xz" ""; do
> +        for name in "$i" "$i.xz" "$i.zst" ""; do
>              [ -z "$name" ] && echo "WARNING: missing firmware $i for module $module"
>              if cp -v --parents --no-preserve=mode lib/firmware/$name "$out" 2>/dev/null; then

That will copy more than one file (though don't know if that can be the case here) and also I think it's really unintuitive here to rely on cp's behavior to keep going if one of the source files doesn't exist (I had to check if it actually does that). Sure, you could write `for name in "$i"{,.xz,.zst}` still, but meh. Above code looks fine to me except for [ instead of [[ (and that's not really something critical).
