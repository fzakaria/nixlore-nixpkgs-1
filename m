From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ultraleap-hand-tracking: init
Date: Sun, 05 Jan 2025 10:47:44 +0000
Message-ID: <310138.rc1903244389@nixpkgs.nixlore.dev>
In-Reply-To: <310138.rc1660305710@nixpkgs.nixlore.dev>
References: <310138@nixpkgs.nixlore.dev> <310138.rc1660305710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310138#discussion_r1903244389
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openxr-ultraleap-layer/package.nix b/pkgs/by-name/op/openxr-ultraleap-layer/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +, dpkg
> +, fetchurl
> +, lib
> +, stdenv
> +, systemdLibs
> +, ultraleap-hand-tracking-service
> +}:
> +stdenv.mkDerivation (finalAttrs: {

We are already pulling in `stdenv.cc.cc` in buildInputs, so we wouldn't really gain anything from using `stdenvNoCC` here.
