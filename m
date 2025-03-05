From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cdparanoia: Fix build for FreeBSD
Date: Wed, 05 Mar 2025 10:12:29 +0000
Message-ID: <387243.rc1981097270@nixpkgs.nixlore.dev>
In-Reply-To: <387243.patch.3d6f19095916@nixpkgs.nixlore.dev>
References: <387243@nixpkgs.nixlore.dev> <387243.patch.3d6f19095916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387243#discussion_r1981097270
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/cdparanoia/default.nix b/pkgs/applications/audio/cdparanoia/default.nix
> @@ -62,13 +63,77 @@ stdenv.mkDerivation rec {
>          hash = "sha256-krfprwls0L3hsNfoj2j69J5k1RTKEQtzE0fLYG9EJKo=";
>        })
>      ]
> -    ++ lib.optional stdenv.hostPlatform.isMusl ./utils.patch;
> +    ++ lib.optional stdenv.hostPlatform.isMusl ./utils.patch
> +    ++ lib.optionals stdenv.hostPlatform.isFreeBSD [

We cannot make those patches unconditional? Otherwise they could easily break with a future update.
