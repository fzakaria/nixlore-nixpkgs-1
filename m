From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zammad: refactor package, module and nixos-test
Date: Tue, 23 Jan 2024 14:06:17 +0000
Message-ID: <277456.rc1463334453@nixpkgs.nixlore.dev>
In-Reply-To: <277456.patch.f41f218e0df5@nixpkgs.nixlore.dev>
References: <277456@nixpkgs.nixlore.dev> <277456.patch.f41f218e0df5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277456#discussion_r1463334453
X-GitHub-Login: Radvendii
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

"before refactoring" is not going to be clear looking at this code outside the context of the PR.
```suggestion
        # cleanup state directory from an earlier version of this module
```

But is this even necessary? Are the extra files hurting anything? If not, I would remove this to simplify the module. Otherwise, I wonder if we can phase it out after a certain amount of time.
