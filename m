From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Sun, 16 Mar 2025 20:28:33 +0000
Message-ID: <369283.rc1997700959@nixpkgs.nixlore.dev>
In-Reply-To: <369283.patch.6b1d9846e9c2@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.patch.6b1d9846e9c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1997700959
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/typst.section.md b/doc/languages-frameworks/typst.section.md
> @@ -0,0 +1,55 @@
> +# Typst {#typst}

I modified a bit the documentation with better clarity, grammar, and structure while taking care of preserving the technical accuracy. Feel free to pick some stuff.

```
# Typst {#typst}

Typst can be configured to include packages from [Typst Universe](https://typst.app/universe/) or custom packages.

## Custom Environment {#typst-custom-environment}

You can create a custom Typst environment with a selected set of packages from **Typst Universe** using the following code. It is also possible to specify a specific version of a Typst package (e.g., `cetz_0_3_0`). A package without a version number will always refer to its latest version.

`nix
typst.withPackages (p: with p; [
  polylux
  cetz_0_3_0
])
`

### Handling Outdated Package Hashes

Since **Typst Universe** does not provide a way to fetch a package with a specific hash, the package hashes in `nixpkgs` can sometimes be outdated. To resolve this issue, you can manually override the package source using the following approach:

`nix
typst.withPackages.override (old: {
  typstPackages = old.typstPackages // {
    polylux = old.typstPackages.polylux.overrideAttrs (oldPolylux: {
      src = fetchurl {
        url = oldPolylux.src.url;
        hash = yourNewPolyluxHash;
      };
    });
  };
}) (p: with p; [
  polylux
  cetz_0_3_0
])
`

## Custom Packages {#typst-custom-packages}

`Nixpkgs` provides a helper function, `buildTypstPackage`, to build custom Typst packages that can be used within the Typst environment. However, all dependencies of the custom package must be explicitly specified in `typstDeps`.

Here's how to define a custom Typst package:

`nix
{ buildTypstPackage, typstPackages, fetchurl }:

buildTypstPackage {
  pname = "my-typst-package";
  version = "0.0.1";
  src = fetchurl { ... };
  typstDeps = with typstPackages; [ cetz_0_3_0 ];
}
`

### Package Scope and Usage

By default, every custom package is scoped under `@preview`, as shown below:

`typst
#import "@preview/my-typst-package:0.0.1": *
`

Since `@preview` is intended for temporary or experimental modifications, it is recommended to use this approach **only for patching existing packages** from **Typst Universe**.

On the other hand, **local packages** are scoped under `@local`, but they are **not** considered part of the Typst environment. This means that local packages must be manually linked to the Typst compiler if needed.
```
