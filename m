From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Sat, 18 May 2024 14:36:09 +0000
Message-ID: <294504.rc1605799485@nixpkgs.nixlore.dev>
In-Reply-To: <294504.patch.73cb40366df1@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev> <294504.patch.73cb40366df1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#discussion_r1605799485
X-GitHub-Login: Ma27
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

Hmm, what was in these references again?
