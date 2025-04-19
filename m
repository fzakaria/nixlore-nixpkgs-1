From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Init grist core at 1.5.1
Date: Sat, 19 Apr 2025 23:15:14 +0000
Message-ID: <376176.rc2051598148@nixpkgs.nixlore.dev>
In-Reply-To: <376176.rc1995803927@nixpkgs.nixlore.dev>
References: <376176@nixpkgs.nixlore.dev> <376176.rc1995803927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376176#discussion_r2051598148
X-GitHub-Login: mweinelt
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

This is just a wrapper for `grist-core.pythonEnv`. If all we want is to create a reusable name binding for that, then that should go into the let block.
