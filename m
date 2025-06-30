From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/README.md: discourage overrideAttrs within Nixpkgs
Date: Mon, 30 Jun 2025 09:42:31 +0000
Message-ID: <421201.patch.0ca42f896882@nixpkgs.nixlore.dev>
In-Reply-To: <421201@nixpkgs.nixlore.dev>
References: <421201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421201/commits/0ca42f8968829457405d0c8a7e0528aa8f66ff01
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This comes up quite a lot in review, and we've just had a close call
with a known vulnerable library version almost being reintroduced
without appropriate knownVulnerabilities markings in an override in
the expression for a leaf package.  Let's take the first step towards
preventing that sort of thing happening again.

Co-authored-by: Robert Hensing <roberth@users.noreply.github.com>
---
 pkgs/README.md | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/README.md b/pkgs/README.md
index ee98b2e7de35..ac6363002e49 100644
--- a/pkgs/README.md
+++ b/pkgs/README.md
@@ -454,6 +454,23 @@ See the Nixpkgs manual for more details on [standard meta-attributes](https://ni
 
 Import From Derivation can be worked around in some cases by committing generated intermediate files to version control and reading those instead.
 
+## `overrideAttrs` and `overridePythonAttrs`
+
+Please do not introduce new uses of `overrideAttrs` or `overridePythonAttrs` in Nixpkgs.
+These functions are useful for out-of-tree code because they allow easy overriding a package without changing its source in Nixpkgs, but when contributing to Nixpkgs you *can* change the source of other packages. So instead of using the escape hatch that is overriding, you should try to provide proper support for the functionality you need, in ways that are visible and can be understood and accounted for by the maintainers of the patched package.
+Using `overrideAttrs` and `overridePythonAttrs` in Nixpkgs causes maintainability problems:
+
+* It's easy for multiple packages to end up duplicating basically the same override without noticing.
+* It's not clear when working on an overridden package that it's being overridden elsewhere in Nixpkgs, so `overrideAttrs` and `overridePythonAttrs` are fragile and can break accidentally when the overridden package is changed.
+* Package maintainers will not be requested for review of overrides, even though they are likely to have important knowledge about the package.
+* It is easy for overridden packages to be forgotten and remain around long after they are no longer necessary.
+* Dependency closures end up being bigger than necessary due to unnecessarily including multiple versions of the same package.
+
+Instead, keep all instances of the same package next to each other, and try to minimize how many different instances of a package are in Nixpkgs.
+If you need a patch applied to a dependency, discuss with the maintainer of that dependency whether it would be acceptable to apply to the main version of the package.
+If you need a different version of a dependency, first try modifying your package to work with the version in Nixpkgs — it's often not very hard! — and if that's not possible, try to factor out a function that can build multiple versions of the package, including the main version.
+If you need to enable or disable optional functionality of a dependency, add an explicit flag to the package and use `override` instead.
+
 ## Sources
 
 Always fetch source files using [Nixpkgs fetchers](https://nixos.org/manual/nixpkgs/unstable/#chap-pkgs-fetchers).
