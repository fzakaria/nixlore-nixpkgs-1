From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-diffutils: init at 0.4.2
Date: Wed, 12 Mar 2025 21:44:39 +0000
Message-ID: <389354.rc1992338009@nixpkgs.nixlore.dev>
In-Reply-To: <389354.patch.e18b38b478d4@nixpkgs.nixlore.dev>
References: <389354@nixpkgs.nixlore.dev> <389354.patch.e18b38b478d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389354#discussion_r1992338009
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uu/uutils-diffutils/package.nix b/pkgs/by-name/uu/uutils-diffutils/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    hash = "sha256-IAgrCkhUC2Tkh+OM1lorpmD0GpsHUauLgU0KcmsvKb4=";
> +  };
> +
> +  cargoDeps = rustPlatform.fetchCargoVendor {
> +    inherit (finalAttrs) src;
> +    name = "uutils-diffutils-${finalAttrs.version}";
> +    hash = "sha256-SiZIp0rJXl0ZqKaxLPtV1nypxSqKXW+NoFLxCVpW4OY=";
> +  };

Why not
```suggestion
  useFetchCargoVendor = true;
  cargoHash = "...";
```
?
