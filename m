From: "Daholli" <Daholli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] msedgedriver: 130.0.2849.1 -> 146.0.3856.72
Date: Sat, 12 Jul 2025 17:49:38 +0000
Message-ID: <393123.rc2202844697@nixpkgs.nixlore.dev>
In-Reply-To: <393123.rc2202782773@nixpkgs.nixlore.dev>
References: <393123@nixpkgs.nixlore.dev> <393123.rc2202782773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393123#discussion_r2202844697
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/msedgedriver/package.nix b/pkgs/by-name/ms/msedgedriver/package.nix
> @@ -7,37 +7,20 @@
> [...]
> -      inherit hash;
> -      stripRoot = false;
> -    };
> +  src = fetchzip {
> +    url = "https://msedgedriver.azureedge.net/${finalAttrs.version}/edgedriver_linux64.zip";
> +    hash = "sha256-jgiAX7q8z+JUzdtsBuf5fPYfOZEEPGGvfbf4dfKKpN0=";
> +    stripRoot = false;
> +  };

yeah whenever edge updates this breaks, so I cant really merge this until I know how to make the hash be updated in both files when the update script runs
