From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ghcjs-dom: build on js backend of ghc 9.8
Date: Tue, 07 May 2024 15:52:24 +0000
Message-ID: <309650.c2098785484@nixpkgs.nixlore.dev>
In-Reply-To: <309650@nixpkgs.nixlore.dev>
References: <309650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309650#issuecomment-2098785484
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [8c61a34](https://github.com/NixOS/nixpkgs/commit/8c61a345004cd0eb42a1cf57698bae895b806450) should simplify this PR a lot! 

Huh, how? DId you mean the `addBuildDepends self.ghcjs-base` shouldn't be needed anymore? 
Looking at that diff it doesn't seem `hackage-packages.nix` changed anything in the dependent packages generation.

With this change, the `ghcjs-base = super.ghcjs-base_0_8_0_0;` override fails but if I remove it I get

```
$ nix-build -A pkgsCross.ghcjs.haskell.packages.ghc98.ghcjs-base                                                                                                                        
error:
(...)
           12|   (self: super: {
           13|     ghcjs-base = addBuildDepends (with self; [
             |     ^
           14|       aeson

       (stack trace truncated; use '--show-trace' to show the full trace)
       error: value is null while a set was expected
```

I think the change also requires removing

https://github.com/NixOS/nixpkgs/blob/8c61a345004cd0eb42a1cf57698bae895b806450/pkgs/development/haskell-modules/configuration-common.nix#L270

so that it builds on `pkgsCross.ghcjs`. 

That in turn makes `nix-build -A haskell.packages.ghc98.ghcjs-base` switch from 
```
error: expression does not evaluate to a derivation (or a set or list of those)
```  
to 
```
(...)
Running phase: buildPhase
Building ghcjs-base-0.8.0.0...
Running phase: checkPhase
Package has no test suites.
Running phase: haddockPhase
Warning: No documentation was generated as this package does not contain a
library. Perhaps you want to use the --executables, --tests, --benchmarks or
--foreign-libraries flags.
Running phase: installPhase
Error: Setup: No executables and no library found. Nothing to do.

error: builder for '/nix/store/nw2fyq4r6vv34nv8jlf9g3dvrkh5i0yv-ghcjs-base-0.8.0.0.drv' failed with exit code 1;
       last 10 log lines:
```
so we probably should set its supported platforms, but that needs the call2nix release. 

Edit: Done
