From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Mon, 20 May 2024 10:39:09 +0000
Message-ID: <294504.rc1606580451@nixpkgs.nixlore.dev>
In-Reply-To: <294504.rc1605799485@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev> <294504.rc1605799485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#discussion_r1606580451
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -131,62 +163,45 @@ let
> [...]
> +        touch "$out/bin/pg_config" && chmod +x "$out/bin/pg_config"
> +        wrapProgram "$dev/bin/pg_config" --argv0 "$out/bin/pg_config"
> +
> +        # postgres shows all the configured paths in the pg_config view.
> +        # To prevent reference cycles between outputs, the paths to the
> +        # dev, doc and man outputs will be removed from that view.
> +        # References to the lib output are kept, because that output is linked
> +        # to from allmost all other binaries anyway.

I can't really tell why all binaries have references to the lib output. Very likely because many of those bins need `libpq` to do useful work.
