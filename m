From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Tue, 28 Nov 2023 10:07:57 +0000
Message-ID: <269551.rc1407517837@nixpkgs.nixlore.dev>
In-Reply-To: <269551.rc1406803344@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev> <269551.rc1406803344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#discussion_r1407517837
X-GitHub-Login: tejing1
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

> I still find it simpler to have this option this way such that you don't have to do the `environment.stub-ld.install = false;` dance in every ldso module.

That much can probably be done more reasonably just by having the `stub-ld` module set `environment.ldso{,32}` with `mkDefault`. Then `nix-ld` doesn't need to do any extra steps to override it, and neither do users.
