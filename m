From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dawarich: init at 0.37.3, nixos/dawarich: init
Date: Tue, 18 Nov 2025 12:05:40 +0000
Message-ID: <423867.rc2537889932@nixpkgs.nixlore.dev>
In-Reply-To: <423867.rc2535294755@nixpkgs.nixlore.dev>
References: <423867@nixpkgs.nixlore.dev> <423867.rc2535294755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423867#discussion_r2537889932
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/dawarich.nix b/nixos/tests/web-apps/dawarich.nix
> @@ -0,0 +1,89 @@
> [...]
> +        enable = true;
> +        localDomain = "localhost";
> +      };
> +
> +      environment.etc.geojson.source = pkgs.fetchurl {
> +        url = "https://github.com/Freika/dawarich/raw/8c24764aa56a084e980e21bc2ffd13a72fd611db/spec/fixtures/files/geojson/export.json";
> +        hash = "sha256-qI00E5ixKTRJduAD+qB3JzvrpoJmC55llNtSiPVyxz4=";
> +      };

Perhaps? But then the file might change/be deleted and the tests fail 🤔 I just wanted some sample geojson file, it's better if it does not change.

Related: should we delete the `spec` dir (2.0M according to `du`) in the installPhase? I don't think the tests are needed at runtime
