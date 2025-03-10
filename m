From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: fix cross for FreeBSD
Date: Mon, 10 Mar 2025 21:02:56 +0000
Message-ID: <387727.rc1988019378@nixpkgs.nixlore.dev>
In-Reply-To: <387727.rc1984078059@nixpkgs.nixlore.dev>
References: <387727@nixpkgs.nixlore.dev> <387727.rc1984078059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387727#discussion_r1988019378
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

> I'd like to take a shot at rewriting pg_config as a script first, before judging whether this hack is too bad for right now or not.

Draft in #388807. I like this approach a lot more, it's much cleaner not only for cross, but also for all the other oddities that we have to fight upstream's pg_config on.
