From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pkgs/top-level: make package sets composable
Date: Wed, 15 Jan 2025 03:36:15 +0000
Message-ID: <303849.rc1915899347@nixpkgs.nixlore.dev>
In-Reply-To: <303849.rc1915865794@nixpkgs.nixlore.dev>
References: <303849@nixpkgs.nixlore.dev> <303849.rc1915865794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303849#discussion_r1915899347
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

I've found that without the overlay above, using a package set in an overlay stack overflows:

```nix
> (pkgs.extend (final: prev: { inherit (final.pkgsStatic) hello; })).hello
error: stack overflow; max-call-depth exceeded
```

So a mechanism to avoid infinite recursion is indeed still needed, however I think the current one is not ideal, as it leads to unwanted no-ops (see the example in my previous comment).
