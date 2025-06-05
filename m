From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/man-db: build cache per package
Date: Thu, 05 Jun 2025 17:50:27 +0000
Message-ID: <414076.rc2129588651@nixpkgs.nixlore.dev>
In-Reply-To: <414076.rc2129144425@nixpkgs.nixlore.dev>
References: <414076@nixpkgs.nixlore.dev> <414076.rc2129144425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414076#discussion_r2129588651
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/man-db.nix b/nixos/modules/misc/man-db.nix
> @@ -7,6 +7,67 @@
> [...]
> +        mkdir -p $out
> +
> +        for in in $packages; do
> +          find "$in" -type f -name index.db -printf '%P\n' | while IFS="" read -r db; do
> +            mkdir -p "$out/$(dirname $db)"
> +            gdbm_dump "$in/$db" | gdbm_load --update --replace --no-meta - "$out/$db"
> +          done
> +        done

Don't know if I would say this is really an improvement though, as the string produced by something like:
```nix
        + (lib.concatMapStringsSep "\n" (input: ''
          find "${input}" -type f -name index.db -printf '%P\n' | while IFS="" read -r db; do
            mkdir -p "$out/$(dirname $db)"
            gdbm_dump "${input}/$db" | gdbm_load --update --replace --no-meta - "$out/$db"
          done
        '') packages)
```

Will be filled up with `gdbm_dump "${input}/$db" | gdbm_load ...` lines referencing empty man caches for packages without man pages that will never run.
