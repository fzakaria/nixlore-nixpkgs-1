From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Sat, 01 Feb 2025 00:16:43 +0000
Message-ID: <369283.c2628605752@nixpkgs.nixlore.dev>
In-Reply-To: <369283@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#issuecomment-2628605752
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Considering there's no need for separate registration of overriding, we could further simplify the typstPackages expression into
```nix
{
  lib,
  callPackage,
}:

lib.makeExtensible (
  final:
  lib.recurseIntoAttrs (
    lib.mapAttrs (
      name: packageSpec:
      callPackage (
        {
          lib,
          buildTypstPackage,
          fetchurl,
        }:
        buildTypstPackage {
          inherit (packageSpec) pname version;

          src = fetchurl {
            inherit (packageSpec) url hash;
          };

          sourceRoot = ".";

          typstDeps = builtins.filter (x: x != null) (
            lib.map (d: (lib.attrsets.attrByPath [ d ] null final)) packageSpec.typstDeps
          );

          meta = {
            inherit (packageSpec) description;
            maintainers = with lib.maintainers; [ cherrypiejam ];
            license = lib.map (lib.getAttr lib.licensesSpdx) packageSpec.license;
          } // (if packageSpec ? "homepage" then { inherit (packageSpec) homepage; } else { });
        }
      ) { }
    ) (lib.importTOML ./typst-packages-from-universe.toml)
  )
)
```
From your previous auto-generated Nix expression, I saw that you expect the Typst packages to take `typstPackages` directly, so there's no need to customize `callPackage` and `callPackages` like `pythonPackages` does. I added an inner `callPackage` to give each package its own `<pkg>.override.`

In my previous suggestion, the `typstPackagesFromUniverse` attribute allows registering an overridden package that could refer to the auto-generated, previous self as `typstPackagesFromUniverse.<name>`. I removed it here since we no longer need it.

Some minor changes include:
- `builtins.map` -> `lib.map`, as `builtins.map` is essentially an implementation of `lib.map` (faster than the ones implemented with the Nix Language).
- `lib.getLicenseFromSpdxId` -> `lib.licensesSpdx`: `lib.getLicensesFromSpdxId` falls back to `{ shortName = "<input SPDX ID>"; }` with a warning message, which is uncatchable without turning all warnings into errors. `lib.getLicenseFromSpdxOr` lets the user decide on the default behavior. After that, we have `lib.spdxLicenses`, which directly exposes the restructured `licenses` set with SPDX ID as its keys. Previous discussions can be found in #333953. I am sorry for the immature design decisions I made.
  The above expression throws an attribute-missing error when the SPDX ID isn't found. If that's too strict, you may want to change it.

The file can now be called `typst-packages.nix`, as it doesn't "combine" the overridden packages from the top-level registration.
