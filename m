From: "aviallon" <aviallon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux kernel: prefer zstd where possible
Date: Sat, 13 Apr 2024 11:32:59 +0000
Message-ID: <302300.rc1563969027@nixpkgs.nixlore.dev>
In-Reply-To: <302300.patch.378177d2693b@nixpkgs.nixlore.dev>
References: <302300@nixpkgs.nixlore.dev> <302300.patch.378177d2693b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302300#discussion_r1563969027
X-GitHub-Login: aviallon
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

I know this is unrelated to the PR, but this is such a weird way to write it.
I wonder why it's not someting like:
```bash
if ! cp -v --parents --no-preserve=mode lib/firmware/$i{,.xz,.zst} "$out" 2>/dev/null; then
    echo "WARNING: missing firmware $i for module $module"
fi
```
