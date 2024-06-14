From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ghcjs-dom: build on js backend of ghc 9.8
Date: Fri, 14 Jun 2024 19:28:07 +0000
Message-ID: <309650.rc1640253924@nixpkgs.nixlore.dev>
In-Reply-To: <309650.rc1591553186@nixpkgs.nixlore.dev>
References: <309650@nixpkgs.nixlore.dev> <309650.rc1591553186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309650#discussion_r1640253924
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/default.nix b/pkgs/development/haskell-modules/default.nix
> @@ -36,6 +37,8 @@ let
>      compilerConfig
>      packageSetConfig
>      overrides
> +  ] ++ lib.optionals stdenv.targetPlatform.isGhcjs [
> +    (configurationJS { inherit pkgs haskellLib; })

> Are you sure this doesn’t work?

Confirmed to be working now. I think the problem is that I originally had
```
    aeson = disableLibraryProfiling super.aeson;
```
which was being replaced by the flat `aeson` override in the 9.8 bit but now we disable profiling globally for JS flavors so this is no longer a problem.
