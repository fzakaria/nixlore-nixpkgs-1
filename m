From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/man-db: build cache per package
Date: Fri, 06 Jun 2025 17:24:24 +0000
Message-ID: <414076.rc2132584275@nixpkgs.nixlore.dev>
In-Reply-To: <414076.rc2131260652@nixpkgs.nixlore.dev>
References: <414076@nixpkgs.nixlore.dev> <414076.rc2131260652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414076#discussion_r2132584275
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

On the system I've been testing this on there are only about 200 of these (out of a total 12.9k~ entries) where the simple replace strategy isn't enough, so it probably shouldn't be too expensive to first do a `gdb_dump ... | gdbm_load --update ...` without `--replace` before falling back to a more complicated replace strategy whenever there are conflicts.

Anyway, help welcome if anyone have deeper familiarity with these types of databases.
