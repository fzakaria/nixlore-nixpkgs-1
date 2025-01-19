From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pkgs/top-level: make package sets composable
Date: Sun, 19 Jan 2025 13:08:03 +0000
Message-ID: <303849.rc1921550412@nixpkgs.nixlore.dev>
In-Reply-To: <303849.rc1915865794@nixpkgs.nixlore.dev>
References: <303849@nixpkgs.nixlore.dev> <303849.rc1915865794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303849#discussion_r1921550412
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -176,155 +176,104 @@ let
> [...]
> -  # - pkgsi686Linux
> -  otherPackageSets = self: super: {
> +  # these will instantiate a new version of allPackages.
> +  otherPackageSets = let
> +    mkPkgs = name: fn: nixpkgsFun (prevArgs: let nixpkgsArgs = fn prevArgs; in nixpkgsArgs // {
> +      overlays = [
> +        (self': super': {
> +          "${name}" = super';

> as it leads to unwanted no-ops (see the example in my previous comment).

Hmmm... what would you expect `pkgs.pkgsStatic.buildPackages.pkgsStatic` to actually do?

I'd argue that once you go down to `buildPackages` and friends, you won't get any sensible package set composition anymore. To use @roberth's words:

> Cross-ness is not an intrinsic, but derived property of a build+host configuration.

All of the package sets we can use and compose are about changing something in the build+host combo. But by going `buildPackages` you are essentially saying: "I'm done with composing, give me the build packages of whatever I have composed now", right?

Now... things like the following seem to have an effect, yes:

```
nix-repl> pkgs.pkgsStatic.buildPackages.pkgsLLVM.stdenv.hostPlatform.useLLVM
true
```

I'd argue that this is not intended, though. pkgsLLVM should not even be available on that level anymore, none of the top-level package sets should. I'd consider fixing this outside the scope of this PR, though.

Anything I am missing?
