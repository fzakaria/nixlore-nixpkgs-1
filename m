From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] headscale (module and package): 0.22.3 -> 0.23.0
Date: Mon, 09 Sep 2024 14:56:30 +0000
Message-ID: <340054.rc1750425804@nixpkgs.nixlore.dev>
In-Reply-To: <340054.patch.abb3b0089b3e@nixpkgs.nixlore.dev>
References: <340054@nixpkgs.nixlore.dev> <340054.patch.abb3b0089b3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340054#discussion_r1750425804
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
> @@ -398,24 +458,27 @@ in {
> [...]
> +
> +    (mkRenamedOptionModule ["services" "headscale" "database" "type"] ["services" "headscale" "settings" "postgres" "type"])
> +    (mkRenamedOptionModule ["services" "headscale" "database" "path"] ["services" "headscale" "settings" "postgres" "path"])
> +    (mkRenamedOptionModule ["services" "headscale" "database" "host"] ["services" "headscale" "settings" "postgres" "host"])
> +    (mkRenamedOptionModule ["services" "headscale" "database" "port"] ["services" "headscale" "settings" "postgres" "port"])
> +    (mkRenamedOptionModule ["services" "headscale" "database" "name"] ["services" "headscale" "settings" "postgres" "name"])
> +    (mkRenamedOptionModule ["services" "headscale" "database" "user"] ["services" "headscale" "settings" "postgres" "user"])
> +    (mkRenamedOptionModule ["services" "headscale" "database" "passwordFile"] ["services" "headscale" "settings" "postgres" "password_file"])

Those left ones are two years old. We should take the existing options instead.

```suggestion

    (mkRenamedOptionModule ["services" "headscale" "settings" "db_type"] ["services" "headscale" "settings" "postgres" "type"])
    (mkRenamedOptionModule ["services" "headscale" "settings" "db_path"] ["services" "headscale" "settings" "postgres" "path"])
    (mkRenamedOptionModule ["services" "headscale" "settings" "db_host"] ["services" "headscale" "settings" "postgres" "host"])
    (mkRenamedOptionModule ["services" "headscale" "settings" "db_port"] ["services" "headscale" "settings" "postgres" "port"])
    (mkRenamedOptionModule ["services" "headscale" "settings" "db_name"] ["services" "headscale" "settings" "postgres" "name"])
    (mkRenamedOptionModule ["services" "headscale" "settings" "db_user"] ["services" "headscale" "settings" "postgres" "user"])
    (mkRenamedOptionModule ["services" "headscale" "settings" "db_passwordFile"] ["services" "headscale" "settings" "postgres" "password_file"])
```
