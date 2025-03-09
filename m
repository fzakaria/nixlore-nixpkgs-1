From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: fix cross for FreeBSD
Date: Sun, 09 Mar 2025 12:09:27 +0000
Message-ID: <387727.rc1986306122@nixpkgs.nixlore.dev>
In-Reply-To: <387727.rc1984078059@nixpkgs.nixlore.dev>
References: <387727@nixpkgs.nixlore.dev> <387727.rc1984078059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387727#discussion_r1986306122
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -377,6 +387,20 @@ let
> [...]
> +          exec > >(sed ${
> +            lib.concatMapStringsSep " " (
> +              output: "-e s@${nativeBuild."${output}"}@${builtins.placeholder output}@g"
> +            ) finalAttrs.outputs
> +          })
> +          exec -a "${builtins.placeholder "out"}/bin/pg_config" "${builtins.placeholder "dev"}/bin/.pg_config_native-wrapped" "\$@"
> +          EOF
> +          chmod +x "$dev/bin/pg_config_native"

> Do you think it's a bad enough hack that it shouldn't be in nixpkgs in order to build what it can?

It is indeed a very bad hack. I'd like to take a shot at rewriting pg_config as a script first, before judging whether this hack is too bad for right now or not.

I will give it a shot and come back with some results.
