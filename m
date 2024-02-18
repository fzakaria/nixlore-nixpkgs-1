From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treedome: 0.3.3 -> 0.4
Date: Sun, 18 Feb 2024 11:26:48 +0000
Message-ID: <289670.rc1493743283@nixpkgs.nixlore.dev>
In-Reply-To: <289670.rc1493735901@nixpkgs.nixlore.dev>
References: <289670@nixpkgs.nixlore.dev> <289670.rc1493735901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289670#discussion_r1493743283
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/treedome/package.nix b/pkgs/by-name/tr/treedome/package.nix
> @@ -35,13 +34,15 @@ let
>  
>      offlineCache = fetchYarnDeps {
>        yarnLock = "${src}/yarn.lock";
> -      sha256 = "sha256-rV5jKKnbMutaG5o8gRKgs/uoKwbIkxAPIcx6VWG7mm4=";
> +      sha256 = "sha256-SU020NgQY2TXbAsGzrXa0gLEt0hllsgD82S5L2lEtKU=";

Prefer `hash = ...` to `sha256 = ...` Both currently work, but the former will make it easier if the algorithm ever needs to change.

Since there could be different hashing algorithms in use, this make sense.

More info: https://nixos.org/manual/nixpkgs/stable/#fetchurl

> Nixpkgs contributors are currently recommended to use hash.
