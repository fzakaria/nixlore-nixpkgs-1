From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fixing `.override` interface stability
Date: Thu, 08 May 2025 08:02:23 +0000
Message-ID: <404946.c2862137188@nixpkgs.nixlore.dev>
In-Reply-To: <404946@nixpkgs.nixlore.dev>
References: <404946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404946#issuecomment-2862137188
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it would be cool if Option 3 can also generate multiple different "variants" of the same package, which is a pattern that I see often in cases where there's a lot of overlap between packages [snip]
> 
> For [#367614](https://github.com/NixOS/nixpkgs/pull/367614) and [#318772](https://github.com/NixOS/nixpkgs/pull/318772) in particular, I currently had to add an additional entry under `by-name` and all it does is to override `qtPackages` with `libsForQt5`. [snip]

By-name by design disallows defining attribute names by any other means than using the directory structure. Option 3 _would_ let you migrate `pkgs/by-name/da/darkly-qt5/package.nix` to `pkgs/by-name/da/darkly-qt5/override.nix` and `pkgs/by-name/kl/klassy-qt5/package.nix` to `pkgs/by-name/kl/klassy-qt5/override.nix`, which avoids clobbering the `.override` interface of the original packages.

RFC140 considered anything requiring `recurseIntoAttrs` a future problem, but a possible extension may be supporting a `packages.nix` which would be evaluated with `callPackages` instead of `callPackage`, allowing you to migrate to using nested attribute sets, i.e. `darkly.{qt5,kde}` and `klassy.{qt5,kde}`. Until something like `packages.nix` is implemented and available however, `override.nix` would let you call `callPackages` yourself directly.

EDIT: this may look like:

```nix
# pkgs/by-name/da/darkly/override.nix
{ lib, callPackages }:
package:
lib.recurseIntoAttrs (callPackages ./packages.nix {});

# pkgs/by-name/da/darkly/packages.nix
{
 callPackage,
 libsForQt5,
 kdePackages,
}:
{
  qt5 = callPackage ./common.nix { qtPackages = libsForQt5; };
  kde = callPackage ./common.nix { qtPackages = kdePackages; };
}

# pkgs/by-name/da/darkly/common.nix
{ ... }: stdenv.mkDerivation { ... }
```
