From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud-notify_push: fix connecting to mysql via socket
Date: Mon, 14 Oct 2024 09:56:52 +0000
Message-ID: <348114.rc1799113853@nixpkgs.nixlore.dev>
In-Reply-To: <348114.patch.b9ca8498aa35@nixpkgs.nixlore.dev>
References: <348114@nixpkgs.nixlore.dev> <348114.patch.b9ca8498aa35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348114#discussion_r1799113853
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud-notify_push.nix b/nixos/modules/services/web-apps/nextcloud-notify_push.nix
> @@ -77,15 +77,22 @@ in
> [...]
> +        isMysql = dbType == "mysql";
> +        isSocket = (isPostgresql && dbHostHasPrefix "/") || (isMysql && dbHostHasPrefix "localhost:/");
>          dbHost = lib.optionalString (cfg.dbhost != null) (if
>            isSocket then
> -            if dbType == "postgresql" then "?host=${cfg.dbhost}" else
> -            if dbType == "mysql" then "?socket=${cfg.dbhost}" else throw "unsupported dbtype"
> +            if isPostgresql then "" else
> +            if isMysql then "@localhost" else throw "unsupported dbtype"

```suggestion
            lib.optionalString isMysql "@localhost"
```
we already throw in line 92, so we can condense this here a bit.
