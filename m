From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Tue, 28 Nov 2023 08:30:50 +0000
Message-ID: <269551.rc1407392547@nixpkgs.nixlore.dev>
In-Reply-To: <269551.rc1406803344@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev> <269551.rc1406803344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#discussion_r1407392547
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

That's essentially what `ldso.nix` is already doing. I could make `stub-ld` a package, but then the message would be set in very much the wrong place, imo. Also, users would need to set 2 options to disable `stub-ld` instead of one (one for the main arch and one for 32bit). I also need to consider backward compatibility for `nix-ld` users, so that pretty much brings us back to the current implementation.

All told, I feel like this approach has more intuitive options for users who aren't necessarily totally clear how this really works, and users who want arbitrary control can always set `environment.ldso` and `environment.ldso32` themselves.
