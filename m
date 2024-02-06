From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixosTests.sourcehut: implement proper integration testing
Date: Tue, 06 Feb 2024 15:47:23 +0000
Message-ID: <271324.rc1480066104@nixpkgs.nixlore.dev>
In-Reply-To: <271324.patch.1c2a4b971eb0@nixpkgs.nixlore.dev>
References: <271324@nixpkgs.nixlore.dev> <271324.patch.1c2a4b971eb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271324#discussion_r1480066104
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/sourcehut/srht-gen-oauth-tok.nix b/nixos/tests/sourcehut/srht-gen-oauth-tok.nix
> @@ -0,0 +1,31 @@
> [...]
> +let
> +  perl = pkgs.perl.withPackages (pps: [
> +    pps.CryptSSLeay
> +    pps.WWWMechanize
> +    pps.XMLLibXML
> +  ]);
> +in
> +stdenv.mkDerivation rec {

This should be placed under normal packages where someone else could reuse it, maybe for their own testing suite.
