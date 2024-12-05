From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librenms: use db socket when set and add package option
Date: Thu, 05 Dec 2024 01:54:41 +0000
Message-ID: <359182.rc1870505281@nixpkgs.nixlore.dev>
In-Reply-To: <359182.patch.d512e0733898@nixpkgs.nixlore.dev>
References: <359182@nixpkgs.nixlore.dev> <359182.patch.d512e0733898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359182#discussion_r1870505281
X-GitHub-Login: NetaliDev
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

This can break things if the `logDir` and the `dataDir` in the override are different from the settings of the module. Therefore, I would prefer to do the overrides in the module like in these examples:

https://github.com/NixOS/nixpkgs/blob/7cd591618e0831316e1bed89a4924d88fd2efb1f/nixos/modules/services/networking/softether.nix#L8
https://github.com/NixOS/nixpkgs/blob/7cd591618e0831316e1bed89a4924d88fd2efb1f/nixos/modules/services/misc/guix/default.nix#L6
