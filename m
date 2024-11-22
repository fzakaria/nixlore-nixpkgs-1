From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-postfix-exporter: add package option and format
Date: Fri, 22 Nov 2024 13:11:48 +0000
Message-ID: <356564.rc1853895492@nixpkgs.nixlore.dev>
In-Reply-To: <356564.patch.7df67599ea83@nixpkgs.nixlore.dev>
References: <356564@nixpkgs.nixlore.dev> <356564.patch.7df67599ea83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356564#discussion_r1853895492
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/postfix.nix b/nixos/modules/services/monitoring/prometheus/exporters/postfix.nix
> @@ -88,18 +94,26 @@ in
>        RestrictAddressFamilies = [ "AF_UNIX" ];
>        SupplementaryGroups = mkIf cfg.systemd.enable [ "systemd-journal" ];
>        ExecStart = ''
> -        ${pkgs.prometheus-postfix-exporter}/bin/postfix_exporter \
> +        ${cfg.package}/bin/postfix_exporter \

```suggestion
        ${lib.getExe cfg.package} \
```
