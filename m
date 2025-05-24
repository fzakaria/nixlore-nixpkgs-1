From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] catnap: init at 0-unstable-2024-11-19, nixos/tests: catnap
Date: Sat, 24 May 2025 17:29:17 +0000
Message-ID: <410591.rc2105890339@nixpkgs.nixlore.dev>
In-Reply-To: <410591.patch.f869a118acfd@nixpkgs.nixlore.dev>
References: <410591@nixpkgs.nixlore.dev> <410591.patch.f869a118acfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410591#discussion_r2105890339
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catnap/fallback-config.patch b/pkgs/by-name/ca/catnap/fallback-config.patch
> @@ -0,0 +1,59 @@
> [...]
> ++    var dstPath = dstArg
> +     # Lads a config file and validates it
> +
> +     # Validate the config file
> +     if not fileExists(cfgPath):
> +-        logError(&"{cfgPath} - file not found!")
> +-    
> ++        cfgPath = "@out@/share/config/config.toml"

we fallback to config.toml, distros.toml shipped within nix store. i.e. they are the default if ~/.config/catnap/... are missing

this need not be done but imo good to have
