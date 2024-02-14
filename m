From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scrutiny-collector: init at 0.7.2
Date: Wed, 14 Feb 2024 04:10:13 +0000
Message-ID: <287582.rc1488860328@nixpkgs.nixlore.dev>
In-Reply-To: <287582.patch.14f82f081fba@nixpkgs.nixlore.dev>
References: <287582@nixpkgs.nixlore.dev> <287582.patch.14f82f081fba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287582#discussion_r1488860328
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/scrutiny-collector.nix b/nixos/modules/services/monitoring/scrutiny-collector.nix
> @@ -0,0 +1,141 @@
> [...]
> +        users.groups.${cfg.group} = lib.mkIf createUser { };
> +        users.users.${cfg.user} = {
> +          description = lib.mkIf createUser "Scrutiny Collector Service User";
> +          createHome = lib.mkIf createUser false;
> +          isSystemUser = lib.mkIf createUser true;
> +          group = lib.mkIf createUser cfg.group;
> +          extraGroups = [ "disk" ];
> +        };

```suggestion
        users.users.${cfg.user} = lib.mkIf createUser {
          description = "Scrutiny Collector Service User";
          createHome = false;
          isSystemUser = true;
          group = cfg.group;
        };
        users.users.${cfg.user}.extraGroups = [ "disk" ];
```
