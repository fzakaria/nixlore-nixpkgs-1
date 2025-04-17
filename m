From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Init grist core at 1.5.1
Date: Thu, 17 Apr 2025 12:17:06 +0000
Message-ID: <376176.rc2048823803@nixpkgs.nixlore.dev>
In-Reply-To: <376176.rc1995803927@nixpkgs.nixlore.dev>
References: <376176@nixpkgs.nixlore.dev> <376176.rc1995803927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376176#discussion_r2048823803
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/grist-core.nix b/nixos/modules/services/web-apps/grist-core.nix
> @@ -0,0 +1,250 @@
> [...]
> +          six
> +          sortedcontainers
> +          stack-data
> +          typing-extensions
> +          unittest-xml-reporting
> +          wrapt
> +        ]);
> +      '';

If we keep this option, default should be `cfg.package.pythonEnv` instead.

IMO we should use `cfg.package.pythonEnv` directly here. Users can still pass an overriden package with a customized pythonEnv. We don't need to offer that through the module system, when the package is already exposed in the module.
