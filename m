From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rainfrog: init at 0.2.4
Date: Mon, 23 Sep 2024 21:57:29 +0000
Message-ID: <342487.rc1772277528@nixpkgs.nixlore.dev>
In-Reply-To: <342487.rc1771271230@nixpkgs.nixlore.dev>
References: <342487@nixpkgs.nixlore.dev> <342487.rc1771271230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342487#discussion_r1772277528
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rainfrog/package.nix b/pkgs/by-name/ra/rainfrog/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    repo = "rainfrog";
> +    rev = "v${version}";
> +    hash = "sha256-2eadWYQbCRd9HkTvzwMo6qeCoFB6359TUpLFY5wkl7s=";
> +  };
> +
> +  cargoHash = "sha256-PVSnooNPzaM96iX7BkYI2r9ZtK19plonzbC8RW/jcNU=";
> +
> +  passthru.updateScript = nix-update-script { };

The test fails because `VERGEN` info has not been filled properly:
```
❮ ./result/bin/rainfrog --version
rainfrog 0.2.4-VERGEN_IDEMPOTENT_OUTPUT (1980-01-01)

Authors: achristmascarl <carl@rainfrog.dev>

Config directory: /home/gaetan/.config/rainfrog
Data directory: /home/gaetan/.local/share/rainfrog
```
For sure, we can merge without this.
