From: "pjungkamp" <pjungkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add Chirpstack packages
Date: Wed, 04 Sep 2024 07:22:54 +0000
Message-ID: <298209.rc1743206072@nixpkgs.nixlore.dev>
In-Reply-To: <298209.rc1742625338@nixpkgs.nixlore.dev>
References: <298209@nixpkgs.nixlore.dev> <298209.rc1742625338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298209#discussion_r1743206072
X-GitHub-Login: pjungkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chirpstack-concentratord/package.nix b/pkgs/by-name/ch/chirpstack-concentratord/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +  stdenv,
> +  rustPlatform,
> +  fetchFromGitHub,
> +  gitUpdater,
> +  protobuf,
> +}:
> +let
> +  libloragw-sx1301 = stdenv.mkDerivation rec {

And if these were to be kept within this derivation, you should at least provide them in `passthru`, so people using `overrideAttrs` or similar have access to these libraries.

See https://nixos.org/manual/nixpkgs/stable/#var-stdenv-passthru
