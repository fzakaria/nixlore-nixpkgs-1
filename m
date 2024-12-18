From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noita-entangled-worlds: init at 0.32.5
Date: Wed, 18 Dec 2024 03:01:11 +0000
Message-ID: <365769.rc1889541268@nixpkgs.nixlore.dev>
In-Reply-To: <365769.patch.baeba6e0bd55@nixpkgs.nixlore.dev>
References: <365769@nixpkgs.nixlore.dev> <365769.patch.baeba6e0bd55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365769#discussion_r1889541268
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noita-entangled-worlds/package.nix b/pkgs/by-name/no/noita-entangled-worlds/package.nix
> @@ -0,0 +1,45 @@
> +{ lib, pkgs }:
> +
> +pkgs.stdenv.mkDerivation rec {

1. This should be `stdenvNoCC` if you aren't compiling anything.
2. Currently, the preferred way to refer to `version` from another attribute is to use the `(finalAttrs: { ... })` pattern instead of `rec`. See #293452 for examples.
