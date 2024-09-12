From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] openmpi: 4.1.6 -> 5.0.3
Date: Thu, 12 Sep 2024 11:01:43 +0000
Message-ID: <327438.rc1756635984@nixpkgs.nixlore.dev>
In-Reply-To: <327438.rc1755864581@nixpkgs.nixlore.dev>
References: <327438@nixpkgs.nixlore.dev> <327438.rc1755864581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327438#discussion_r1756635984
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openmpi/default.nix b/pkgs/development/libraries/openmpi/default.nix
> @@ -1,136 +1,270 @@
> [...]
> +            "g++"
> +            "${targetPackages.stdenv.cc}/bin/${targetPackages.stdenv.cc.targetPrefix}c++"
> +          ];
> +        }
> +        // lib.optionalAttrs fortranSupport {
> +          "fort" = [
> +            "gfortran"
> +            "${targetPackages.gfortran}/bin/${targetPackages.gfortran.targetPrefix}gfortran"

> EDIT: disregard the below, it should be for when `openmpi` goes in `nativeBuildInputs` right?

Correct. I'm not sure how to test that with `nix-repl` like tests as you tried to demonstrate, but yes.
