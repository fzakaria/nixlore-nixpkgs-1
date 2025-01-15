From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librest: fix and enable strictDeps
Date: Wed, 15 Jan 2025 18:43:52 +0000
Message-ID: <374092.rc1917177931@nixpkgs.nixlore.dev>
In-Reply-To: <374092.patch.f2c733a28bdd@nixpkgs.nixlore.dev>
References: <374092@nixpkgs.nixlore.dev> <374092.patch.f2c733a28bdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374092#discussion_r1917177931
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librest/default.nix b/pkgs/development/libraries/librest/default.nix
> @@ -28,12 +28,18 @@ stdenv.mkDerivation rec {
>      sha256 = "0513aad38e5d3cedd4ae3c551634e3be1b9baaa79775e53b2dba9456f15b01c9";
>    };
>  
> +  # pkg-config doesn't look in $PATH if strictDeps is on

We prefer having all the phases in the bottom, see https://discourse.nixos.org/t/document-attribute-ordering-in-package-expressions/4887.

Also can you please move the comment inside the string so that it does not get uncoupled if more commands are added?
