From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: fix cross for FreeBSD
Date: Thu, 06 Mar 2025 21:28:29 +0000
Message-ID: <387727.rc1984078059@nixpkgs.nixlore.dev>
In-Reply-To: <387727.patch.247053e4accc@nixpkgs.nixlore.dev>
References: <387727@nixpkgs.nixlore.dev> <387727.patch.247053e4accc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387727#discussion_r1984078059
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

So the idea here is, that you're replacing the native paths with the cross paths, right?

But this is not the only thing that pg_config is returning. It is also returning CFLAGS etc. - and those could be different between native and cross builds, too.

This seems very fragile.

With all the pg_config hackery that we already do elsewhere... we should seriously consider to just write our own shell-script based pg_config implementation doing exactly the right things, which could be run for both native and cross cases.
