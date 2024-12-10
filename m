From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librenms: use db socket when set and add package option
Date: Tue, 10 Dec 2024 17:13:31 +0000
Message-ID: <359182.rc1878501612@nixpkgs.nixlore.dev>
In-Reply-To: <359182.rc1870505281@nixpkgs.nixlore.dev>
References: <359182@nixpkgs.nixlore.dev> <359182.rc1870505281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359182#discussion_r1878501612
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/librenms.nix b/nixos/modules/services/monitoring/librenms.nix
> @@ -59,6 +54,16 @@ in
> [...]
> +      type = types.package;
> +      default = pkgs.librenms.override {
> +        logDir = cfg.logDir;
> +        dataDir = cfg.dataDir;
> +      };
> +      defaultText = "pkgs.librenms.override { logDir = cfg.logDir; dataDir = cfg.dataDir; }";
> +      description = "LibreNMS package to use.";
> +    };

The cron job I'm using is using the `librenms` package, but to find the config it needs to use the internal `dataDir` variable that is set on the package. If you now change the `services.librenms.dataDir` the package won't have the correct data dir set since the package only exposes the raw package without the overrides set in the module. In my use cases where I use the default, this will not cause any issues but if you change it, you might run into issues.

 https://github.com/NixOS/nixpkgs/blob/26abd85e2c1b78dc403cfa38aeb1efa31c5103f4/nixos/modules/services/monitoring/librenms.nix#L8-L11

```nix
services.cron.systemCronJobs = [
  "27 * * * * ${config.services.librenms.user} ${pkgs.python3}/bin/python ${config.services.librenms.package}/snmp-scan.py >> /dev/null 2>&1"
];
```
