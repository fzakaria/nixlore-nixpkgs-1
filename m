From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Sat, 25 Jan 2025 18:53:13 +0000
Message-ID: <369283.c2614064967@nixpkgs.nixlore.dev>
In-Reply-To: <369283@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#issuecomment-2614064967
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should consider applying `lib.recurseIntoAttrs` to `pkgs.typstPackages` to make it `nix search`-able and allow the CI and nixpkgs-review to check them. (The current CI shows no package addition, which is incorrect.)

There should also be a way to override/extend them (e.g., `typstPackages.extend`), as packages inside depend on each other.

Tother with https://github.com/NixOS/nixpkgs/pull/369283#issuecomment-2613867448 , we could have a `pkgs/by-name/ty/typst/typst-packages-combined.nix` that looks like:

```nix
{
  lib,
  config,
  pkgs,
  typst ? pkgs.typst,
}:

# TODO: Add splicing support
lib.makeExtensible (
  final:
  let
    typstPackagesFromUniverse = lib.mapAttrs (
      name: packageSpec:
      final.buildTypstPackage {
        # Package definitions based on packageSpec
      }
    ) (lib.importTOML ./typs-packages-from-universe.toml);
  in
  lib.recurseIntoAttrs {

    inherit typst;

    buildTypstPackage = pkgs.callPackage ../../../build-support/build-typst-package.nix { };

    callPackage = lib.callPackageWith (pkgs // final);
    callPackages = lib.callPackagesWith (pkgs // final);

    inherit typstPackagesFromUniverse;
  }
  // typstPackagesFromUniverse
  // import ../../../top-level/typst-packages.nix { inherit lib config pkgs; } final
)
```

and `pkgs/top-level/typst-packages.nix` like:

```nix
{
  lib,
  config,
  pkgs,
}:
final: {
  # Manually defined/overridden Typst packages
}
```
