From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zammad: refactor package, module and nixos-test
Date: Sat, 03 Feb 2024 14:02:54 +0000
Message-ID: <277456.rc1477069671@nixpkgs.nixlore.dev>
In-Reply-To: <277456.rc1463334453@nixpkgs.nixlore.dev>
References: <277456@nixpkgs.nixlore.dev> <277456.rc1463334453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277456#discussion_r1477069671
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/zammad.nix b/nixos/modules/services/development/zammad.nix
> @@ -281,54 +294,51 @@ in
> [...]
> -                  --command "SELECT COUNT(*) FROM pg_class c \
> -                            JOIN pg_namespace s ON s.oid = c.relnamespace \
> -                            WHERE s.nspname NOT IN ('pg_catalog', 'pg_toast', 'information_schema') \
> -                              AND s.nspname NOT LIKE 'pg_temp%';" | sed -n 3p` -eq 0 ]; then
> +        # needed for cleanup
> +        shopt -s extglob
> +
> +        # cleanup state directory from module before refactoring

I have linked this PR there, so now it should be clear which refactoring I mean. And I think we can remove the cleanup after a year or so, but until then I would like to keep the cleanup in the module.
