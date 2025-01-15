From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pkgs/top-level: make package sets composable
Date: Wed, 15 Jan 2025 02:32:24 +0000
Message-ID: <303849.rc1915865794@nixpkgs.nixlore.dev>
In-Reply-To: <303849.patch.2acca93befe5@nixpkgs.nixlore.dev>
References: <303849@nixpkgs.nixlore.dev> <303849.patch.2acca93befe5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303849#discussion_r1915865794
X-GitHub-Login: m-bdf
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

Is this overlay still needed now that the package sets are composable?

It forces accessing an already accessed package set to be a no-op, which it now already is without the overlay for simple cases (e.g. `pkgsStatic.pkgsStatic`), and I believe is not desirable for more complex cases (e.g. when using `buildPackages`):

```nix
> pkgs.pkgsStatic.buildPackages.pkgsStatic.stdenv.hostPlatform.libc
"glibc"
```
