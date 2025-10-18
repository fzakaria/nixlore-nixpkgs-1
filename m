From: "andrewzah" <andrewzah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: optional FIPS module support for openssl 3.x
Date: Sat, 18 Oct 2025 17:07:52 +0000
Message-ID: <324013.c3418667558@nixpkgs.nixlore.dev>
In-Reply-To: <324013@nixpkgs.nixlore.dev>
References: <324013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324013#issuecomment-3418667558
X-GitHub-Login: andrewzah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@IncredibleLaser apologies for not responding earlier. This is one way you could implement a custom openssl as an overlay:
```nix
# e.g. in your flake.nix, wherever you set up `pkgs`
pkgs = import nixpkgs {
  inherit system;
  overlays = import ./overlays.nix { };
};
```
```nix
# overlays.nix
{
  nixpkgs,
  system,
  ...
}: let
  currPkgs = nixpkgs.legacyPackages."${system}";

  openssl = # e.g. pkgs.callPackage ./pkgs/openssl {};
in [
  (pkgsFinal: pkgsPrev: {
    inherit openssl;
  })
]
```
---
Anyways, doing this is going to cause a LOT of rebuilds, basically the entire world. I only recently learned about `system.replaceDependencies`, e.g.

```nix
{
  system.replaceDependencies.replacements = [ ({
    oldDependency = pkgs.openssl;
    newDependency = myOpenssl;
  }) ];
}
```
It's [implemented here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/replace-dependencies.nix).
