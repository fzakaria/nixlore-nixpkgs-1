From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nextcloud: add recognize app
Date: Sun, 18 Aug 2024 12:14:26 +0000
Message-ID: <333545.rc1720963274@nixpkgs.nixlore.dev>
In-Reply-To: <333545.patch.0479e6ee9624@nixpkgs.nixlore.dev>
References: <333545@nixpkgs.nixlore.dev> <333545.patch.0479e6ee9624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333545#discussion_r1720963274
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/default.nix b/pkgs/servers/nextcloud/packages/default.nix
> @@ -2,10 +2,10 @@
> [...]
>  # Slightly modified
>  
> -{ lib, pkgs, newScope, apps }:
> -
> +{ lib, pkgs, newScope, ncVersion }:
>  let packages = self:
>    let
> +    apps = lib.importJSON (../servers/nextcloud/packages/. + (builtins.toPath "${ncVersion}.json"));

```suggestion
    apps = lib.importJSON (../servers/nextcloud/packages/ + "${ncVersion}.json");
```
IIRC
