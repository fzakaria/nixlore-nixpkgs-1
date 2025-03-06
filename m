From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: fix cross for FreeBSD
Date: Thu, 06 Mar 2025 22:11:32 +0000
Message-ID: <387727.rc1984121444@nixpkgs.nixlore.dev>
In-Reply-To: <387727.rc1984078059@nixpkgs.nixlore.dev>
References: <387727@nixpkgs.nixlore.dev> <387727.rc1984078059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387727#discussion_r1984121444
X-GitHub-Login: rhelmot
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

I agree, it is potentially very fragile. I don't really know how to approach the "correct" solution though, and this does seem to work while at the same time being simple enough that its intent (I can document this inline) is pretty basic and can be easily understood as a hack to be replaced as soon as it gives anyone trouble.

Do you think it's a bad enough hack that it shouldn't be in nixpkgs in order to build what it can?
