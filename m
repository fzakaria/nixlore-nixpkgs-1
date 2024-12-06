From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librenms: use db socket when set and add package option
Date: Fri, 06 Dec 2024 20:37:51 +0000
Message-ID: <359182.rc1873963086@nixpkgs.nixlore.dev>
In-Reply-To: <359182.rc1870505281@nixpkgs.nixlore.dev>
References: <359182@nixpkgs.nixlore.dev> <359182.rc1870505281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359182#discussion_r1873963086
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

I see the issue, the problem is I would love to have a way to expose the package that I don't have to manually configure to use `snmp-scan.py` and make sure it's in sync with the module:
https://github.com/rhoriguchi/nixos-setup/blob/09144a8ab216251cc6b60e9050e9c48acc8718dc/configuration/devices/headless/router/librenms.nix#L97-L99

How about adding some checks so that the package and the options have to be the same?

Other solution I see is to add a config option where you can enable the `snmp-scan.py` as cron job.

---

I have the same issue with the `lnmsWrapperr`: 
https://github.com/rhoriguchi/nixos-setup/blob/09144a8ab216251cc6b60e9050e9c48acc8718dc/configuration/devices/headless/router/librenms.nix#L72-L75
