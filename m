From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Tue, 28 Nov 2023 10:12:33 +0000
Message-ID: <269551.rc1407523785@nixpkgs.nixlore.dev>
In-Reply-To: <269551.rc1406803344@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev> <269551.rc1406803344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#discussion_r1407523785
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/ldso.nix b/nixos/modules/config/ldso.nix
> @@ -0,0 +1,61 @@
> [...]
> +  ldsoBasename = last (splitString "/" pkgs.stdenv.cc.bintools.dynamicLinker);
> +
> +  pkgs32 = pkgs.pkgsi686Linux;
> +  libDir32 = pkgs32.stdenv.hostPlatform.libDir;
> +  ldsoBasename32 = last (splitString "/" pkgs32.stdenv.cc.bintools.dynamicLinker);
> +in {
> +  options = {
> +    environment.ldso = mkOption {

I hadn't considered that scenario; having both lds enabled for different arches.

I had assumed nix-ld worked multiarch.
