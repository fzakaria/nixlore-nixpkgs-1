From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] GNOME updates 2025-07-13
Date: Mon, 14 Jul 2025 00:01:30 +0000
Message-ID: <424850.rc2203636760@nixpkgs.nixlore.dev>
In-Reply-To: <424850.rc2203488496@nixpkgs.nixlore.dev>
References: <424850@nixpkgs.nixlore.dev> <424850.rc2203488496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424850#discussion_r2203636760
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libglycin/package.nix b/pkgs/by-name/li/libglycin/package.nix
> @@ -71,10 +73,33 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +                lib.makeBinPath [
> +                  common-updater-scripts
> +                ]
> +              }
> +              update-source-version libglycin --ignore-same-version --source-key=cargoDeps.vendorStaging > /dev/null
> +            ''
> +          ];
> +          # Experimental feature: do not copy!

Yes, I am aware of this line when copying, I assume @jtojnar's idea is to discourage using outside Nixpkgs.

https://github.com/NixOS/nixpkgs/blob/9137e671a2e2f5b46748ae21b21737b3f4194883/pkgs/common-updater/combinators.nix#L5-L7

https://github.com/NixOS/nixpkgs/blob/9137e671a2e2f5b46748ae21b21737b3f4194883/pkgs/common-updater/combinators.nix#L16-L22

The validation requires when exactly one script declaring `commit` feature (in this case `gnome.updateScript`), other scripts need to explicitly declare `silent`.

https://github.com/NixOS/nixpkgs/blob/49606d943aa634938c6b74f35125e6b7a2ba2bc7/pkgs/common-updater/combinators.nix#L127-L129

https://github.com/NixOS/nixpkgs/blob/49606d943aa634938c6b74f35125e6b7a2ba2bc7/pkgs/common-updater/combinators.nix#L138
