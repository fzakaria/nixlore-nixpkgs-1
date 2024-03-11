From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Performance benchmark for drv-parts/dream2nix compared to bare derivations
Date: Mon, 11 Mar 2024 17:27:52 +0000
Message-ID: <295030.c1989025227@nixpkgs.nixlore.dev>
In-Reply-To: <295030@nixpkgs.nixlore.dev>
References: <295030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295030#issuecomment-1989025227
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the message @DavHau shared [on Matrix](https://matrix.to/#/!djTaTBQyWEPRQxrPTb:nixos.org/$muE2XE-sj2n-9LsM88zq6L3Mttk3z0opDb5-zYyShsE?via=nixos.org&via=matrix.org&via=nixos.dev) that I think is valuable enough to be more persistent:

> DISCLAIMER: This is just an experiment
> 
> I made [this fork](https://github.com/DavHau/nixpkgs/tree/derivation-modules) of nixpkgs, which uses the module system for all mkDerivation based packages. All changes are contained in the latest commit.
> 
> Done:
> 
> - in make-derivation.nix replace call to `builtins.derivation` with `lib.evalModules`
> - declare interface using the module system
> - its based on Robert Hensing (roberth) 's [WIP record type](https://github.com/NixOS/nixpkgs/pull/257511) for performance reasons (submodule+freeform was quite slow)
> - the defined options are incomplete -> unknown fields default to `types.raw`
> - added `modules` argument to mkDerivation allowing user to pass extra modules (cool, but still requires calling overrideAttrs which is weird)
> - pass through `.mix` function for each derivation, that allows passing a single module to extend the derivation.
> 
> Example usage:
> 
> ## Overriding
> 
> overriding before:
> 
> ```
> firefox.overrideAttrs (old: {buildInputs = old.buildInputs or [] ++ [hello];})
> ```
> 
> overriding after:
> 
> ```
> firefox.mix {derivation.buildInputs = [hello];}
> ```
> 
> - no need to pass function
> - no need to handle previous value
> - no need to handle default
> - no need to implement merge
> 
> ## Type Checking
> 
> ```
> nix-repl> firefox.mix {derivation.buildInputs = {};}
> error:
> [...]
>        error: A definition for option `derivation.buildInputs' is not of type `list of (null or package or path)'.
>        [...]
> ```
> 
> ## Performance
> 
> (None of these findings are thoroughly tested or statistically sound)
> 
> - Overhead on packages with small closure is little (~10% for pkgs.hello)
> - Overhead on packages with large closure is high: (~100% for pkgs.firefox)
> - Overhead when evaluating all packages is between 100 to 200%
> 
> Other findings:
> 
> - Increasing the number of type checked fields didn't seem to increase the overhead significantly
> 
> My main question is: What are the next steps? Is there something useful to make out of this?
> Some Ideas:
> 
> - deliver this as an overlay to allow experimentation on any nixpkgs version
> - finish the interface declaration and make a CI job for nixpkgs that does type checking for all packages (we did notice that some packages pass weird types to some fields, like a list of lists for build inputs. It just doesn't end up being a problem because of how stuff gets converted to strings in `derivation`)
> - do some more sophisticated benchmarks that can be reproduced and used to optimize the module system.
