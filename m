From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/envision: Add udev rules
Date: Wed, 10 Jul 2024 14:18:38 +0000
Message-ID: <325697.rc1672371319@nixpkgs.nixlore.dev>
In-Reply-To: <325697.patch.e3e16de91097@nixpkgs.nixlore.dev>
References: <325697@nixpkgs.nixlore.dev> <325697.patch.e3e16de91097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325697#discussion_r1672371319
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/envision.nix b/nixos/modules/programs/envision.nix
> @@ -19,6 +19,12 @@ in
> [...]
>          default = true;
>        };
> +
> +      otherPackages = {
> +        xr-hardware = lib.mkPackageOption pkgs "xr-hardware" {};
> +
> +        android-udev-rules = lib.mkPackageOption pkgs "android-udev-rules" {};
> +      };

We might be able to omit this. I don't think many modules expose auxiliary packages like this.
