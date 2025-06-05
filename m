From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/man-db: build cache per package
Date: Thu, 05 Jun 2025 15:36:55 +0000
Message-ID: <414076.rc2129144425@nixpkgs.nixlore.dev>
In-Reply-To: <414076.patch.5a60010f3893@nixpkgs.nixlore.dev>
References: <414076@nixpkgs.nixlore.dev> <414076.patch.5a60010f3893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414076#discussion_r2129144425
X-GitHub-Login: doronbehar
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

I have a suggestion which you may like: Take the list of packages and using Nix, create a Bash string that will run the `find` loop for each package - this way it'd be easier to evaluate the commands and also see the paths to the packages without running the commands (can ease debugging).
