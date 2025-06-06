From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/man-db: build cache per package
Date: Fri, 06 Jun 2025 01:24:20 +0000
Message-ID: <414076.rc2131260652@nixpkgs.nixlore.dev>
In-Reply-To: <414076.patch.5a60010f3893@nixpkgs.nixlore.dev>
References: <414076@nixpkgs.nixlore.dev> <414076.patch.5a60010f3893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414076#discussion_r2131260652
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/man-db.nix b/nixos/modules/misc/man-db.nix
> @@ -69,14 +69,89 @@ in
> [...]
> -              mandb -C man.conf -psc >/dev/null 2>&1
> +              # don't fail if there are no man pages
> +              mkdir -p $out
> +
> +              for in in $packages; do
> +                find "$in" -type f -name index.db -printf '%P\n' | while IFS="" read -r db; do
> +                  mkdir -p "$out/$(dirname $db)"
> +                  gdbm_dump "$in/$db" | gdbm_load --update --replace --no-meta - "$out/$db"

This doesn't work as it will replace entries with the same name in different sections if they're from different packages, e.g:
```
tee\000 \ttee\t1\ttee\t2\000
tee\t1\000 -\t1\t1\t1\t0\tB\t-\t-\tgz\tread from standard input and write to standard output and files\000
tee\t2\000 -\t2\t2\t1\t0\tB\t-\t-\tgz\tduplicating pipe content\000
```
Ends up looking like
```
tee\000 -\t1\t1\t1\t0\tA\t-\t-\tgz\tread from standard input and write to standard output and files\000
```
