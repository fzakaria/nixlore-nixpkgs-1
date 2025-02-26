From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] biome: skip broken tests
Date: Wed, 26 Feb 2025 12:12:48 +0000
Message-ID: <384904.rc1971478747@nixpkgs.nixlore.dev>
In-Reply-To: <384904.rc1971303488@nixpkgs.nixlore.dev>
References: <384904@nixpkgs.nixlore.dev> <384904.rc1971303488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384904#discussion_r1971478747
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/biome/package.nix b/pkgs/by-name/bi/biome/package.nix
> @@ -33,12 +33,14 @@ rustPlatform.buildRustPackage rec {
> [...]
>    cargoBuildFlags = [ "-p=biome_cli" ];
> -  cargoTestFlags =
> -    cargoBuildFlags
> -    ++
> -    # skip a broken test from v1.7.3 release
> -    # this will be removed on the next version
> -    [ "-- --skip=diagnostics::test::termination_diagnostic_size" ];
> +  cargoTestFlags = cargoBuildFlags ++ [

This PR is already merged. Wouldn’t it be more constructive to open a new one with your proposed fix?
