From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librenms: use db socket when set and add package option
Date: Tue, 10 Dec 2024 17:02:28 +0000
Message-ID: <359182.rc1878484389@nixpkgs.nixlore.dev>
In-Reply-To: <359182.rc1870505281@nixpkgs.nixlore.dev>
References: <359182@nixpkgs.nixlore.dev> <359182.rc1870505281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359182#discussion_r1878484389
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

Why do you think that this will cause issues? The whole idea behind these variables in the package is that you can change the `dataDir` and the `logDir` in the module.
