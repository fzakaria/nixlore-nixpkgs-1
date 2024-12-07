From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librenms: use db socket when set and add package option
Date: Sat, 07 Dec 2024 10:22:17 +0000
Message-ID: <359182.rc1874391957@nixpkgs.nixlore.dev>
In-Reply-To: <359182.rc1870505281@nixpkgs.nixlore.dev>
References: <359182@nixpkgs.nixlore.dev> <359182.rc1870505281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359182#discussion_r1874391957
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

Both of my examples still have a package option. They just do the package override in the module.

So I have no problem with the package option, I just want the package override to happen in the module.
