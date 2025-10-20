From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zabbix: override php version for zabbix 6
Date: Mon, 20 Oct 2025 13:43:34 +0000
Message-ID: <417602.rc2445066383@nixpkgs.nixlore.dev>
In-Reply-To: <417602.patch.f18e8bfe9052@nixpkgs.nixlore.dev>
References: <417602@nixpkgs.nixlore.dev> <417602.patch.f18e8bfe9052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417602#discussion_r2445066383
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/zabbix.nix b/nixos/modules/services/web-apps/zabbix.nix
> @@ -280,6 +280,8 @@ in
>      services.phpfpm.pools.zabbix = {
>        inherit user;
>        group = config.services.${cfg.frontend}.group;
> +      phpPackage =
> +        if cfg.package == pkgs.zabbix.web then pkgs.php83 else config.services.phpfpm.phpPackage;

```suggestion
      phpPackage =
        if cfg.package == pkgs.zabbix.web then pkgs.php83 else pkgs.php84;
```
to not ugprade to 8.5 on accident
