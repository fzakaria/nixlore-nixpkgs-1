From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pkgs/top-level: make package sets composable
Date: Fri, 24 May 2024 19:51:24 +0000
Message-ID: <303849.rc1613956443@nixpkgs.nixlore.dev>
In-Reply-To: <303849.patch.2acca93befe5@nixpkgs.nixlore.dev>
References: <303849@nixpkgs.nixlore.dev> <303849.patch.2acca93befe5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303849#discussion_r1613956443
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -270,14 +271,12 @@ let
> [...]
> -          then makeMuslParsedPlatform stdenv.hostPlatform.parsed
> -          else stdenv.hostPlatform.parsed;
> -        gcc = lib.optionalAttrs (stdenv.hostPlatform.system == "powerpc64-linux") { abi = "elfv2"; } //
> -          stdenv.hostPlatform.gcc or {};
> +      } // lib.optionalAttrs stdenv.isLinux {
> +        parsed = makeMuslParsedPlatform stdenv.hostPlatform.parsed;
> +      } // lib.optionalAttrs (stdenv.hostPlatform.system == "powerpc64-linux") {
> +        gcc.abi = "elfv2";

I also had to resolve conflicts over the meanwhile merged #283460. Would be good if those involved there could have another look here (@rodarima, @alyssais, @K900).

Essentially any changes to `stdenv.hostPlatform.gcc` should now be assumed to have been passed via `crossSystem0`. Does that make sense?
