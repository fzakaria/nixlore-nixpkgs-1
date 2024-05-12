From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boosteroid: init at 1.8.4
Date: Sun, 12 May 2024 08:42:02 +0000
Message-ID: <300361.rc1597583546@nixpkgs.nixlore.dev>
In-Reply-To: <300361.patch.c5da52e1f2c7@nixpkgs.nixlore.dev>
References: <300361@nixpkgs.nixlore.dev> <300361.patch.c5da52e1f2c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300361#discussion_r1597583546
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/boosteroid/package.nix b/pkgs/by-name/bo/boosteroid/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +}:
> +stdenv.mkDerivation {
> +  name = "boosteroid";
> +  version = "1.8.4";
> +
> +  # They don't provide a way to download a specific version, and I didn't find developer contacts yet.
> +  src = fetchurl {
> +    url = "https://boosteroid.com/linux/installer/boosteroid-install-x64.deb";

This is problematic, as every user has to download this from upstream instead of `cache.nixos.org` (because we can't host unfree binaries), causing build failures whenever upstream decides to update the binary.
