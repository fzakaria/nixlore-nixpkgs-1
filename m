From: "Bryan Lai" <bryanlais@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tectonic-unwrapped, biber-for-tectonic: link to tectonic.{unwrapped,biber}
Date: Thu, 13 Feb 2025 07:30:44 +0000
Message-ID: <381668.patch.45726efcc886@nixpkgs.nixlore.dev>
In-Reply-To: <381668@nixpkgs.nixlore.dev>
References: <381668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381668/commits/45726efcc8869129fedcf2bbfa40b18f2691878e
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We do not use aliases because we would like these attributes to be
discoverable by consumers on search.nixos.org, which currently sets
`allowAliases = false`. This behavior is defined in:

- pkgs/top-level/packages-config.nix

Also we do not want to split and scatter these highly related packages
into far away subdirectories, therefore we simply redirect them to the
expressions defined under `pkgs/by-name/te/tectonic/`.
---
 pkgs/by-name/te/tectonic/biber.nix     |  2 +-
 pkgs/by-name/te/tectonic/package.nix   | 18 ++++++++----------
 pkgs/by-name/te/tectonic/unwrapped.nix | 12 ++++++------
 pkgs/top-level/all-packages.nix        |  6 ++----
 4 files changed, 17 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/te/tectonic/biber.nix b/pkgs/by-name/te/tectonic/biber.nix
index baa7b05aeda7..635c51043eb5 100644
--- a/pkgs/by-name/te/tectonic/biber.nix
+++ b/pkgs/by-name/te/tectonic/biber.nix
@@ -1,5 +1,5 @@
 /*
-  This package, `biber-for-tectonic`, provides a compatible version of `biber`
+  This package, `tectonic.biber`, provides a compatible version of `biber`
   as an optional runtime dependency of `tectonic`.
 
   The development of tectonic is slowing down recently, such that its `biber`
diff --git a/pkgs/by-name/te/tectonic/package.nix b/pkgs/by-name/te/tectonic/package.nix
index 90080d277e43..f4791f5ccc2c 100644
--- a/pkgs/by-name/te/tectonic/package.nix
+++ b/pkgs/by-name/te/tectonic/package.nix
@@ -2,21 +2,19 @@
   lib,
   symlinkJoin,
   tectonic,
-  tectonic-unwrapped,
-  biber-for-tectonic,
   makeBinaryWrapper,
   callPackage,
 }:
 
 symlinkJoin {
-  name = "${tectonic-unwrapped.pname}-wrapped-${tectonic-unwrapped.version}";
-  paths = [ tectonic-unwrapped ];
+  name = "${tectonic.unwrapped.pname}-wrapped-${tectonic.unwrapped.version}";
+  paths = [ tectonic.unwrapped ];
 
   nativeBuildInputs = [ makeBinaryWrapper ];
 
   passthru = {
-    unwrapped = tectonic-unwrapped;
-    biber = biber-for-tectonic;
+    unwrapped = callPackage ./unwrapped.nix { };
+    biber = callPackage ./biber.nix { };
     tests = callPackage ./tests.nix { };
 
     # The version locked tectonic web bundle, redirected from:
@@ -38,7 +36,7 @@ symlinkJoin {
     #
     # Upstream is updating it's online TeX bundle slower then
     # https://github.com/plk/biber. That's why we match here the `bundleURL`
-    # version with that of `biber-for-tectonic`. See also upstream discussion:
+    # version with that of `tectonic.biber`. See also upstream discussion:
     #
     # https://github.com/tectonic-typesetting/tectonic/discussions/1122
     #
@@ -46,14 +44,14 @@ symlinkJoin {
     # TeX bundle won't be updated and hence the biblatex distributed there
     # won't require a higher version of biber.
     + ''
-      makeWrapper ${lib.getBin tectonic-unwrapped}/bin/tectonic $out/bin/tectonic \
-        --prefix PATH : "${lib.getBin biber-for-tectonic}/bin" \
+      makeWrapper ${lib.getBin tectonic.unwrapped}/bin/tectonic $out/bin/tectonic \
+        --prefix PATH : "${lib.getBin tectonic.biber}/bin" \
         --add-flags "--web-bundle ${tectonic.passthru.bundleUrl}" \
         --inherit-argv0 ## make sure binary name e.g. `nextonic` is passed along
       ln -s $out/bin/tectonic $out/bin/nextonic
     '';
 
-  meta = tectonic-unwrapped.meta // {
+  meta = tectonic.unwrapped.meta // {
     description = "Tectonic TeX/LaTeX engine, wrapped with a compatible biber";
     maintainers = with lib.maintainers; [
       doronbehar
diff --git a/pkgs/by-name/te/tectonic/unwrapped.nix b/pkgs/by-name/te/tectonic/unwrapped.nix
index 58c92c1dc4af..ce6e3d6fd8ef 100644
--- a/pkgs/by-name/te/tectonic/unwrapped.nix
+++ b/pkgs/by-name/te/tectonic/unwrapped.nix
@@ -1,8 +1,8 @@
 /*
-  This file provides the `tectonic-unwrapped` package. On the other hand,
-  the `tectonic` package is defined in `./wrapper.nix`, by wrapping
-  - [`tectonic-unwrapped`](./default.nix) i.e. this package, and
-  - [`biber-for-tectonic`](./biber.nix),
+  This file provides the `tectonic.unwrapped` package. On the other hand,
+  the `tectonic` package is defined in `./package.nix`, by wrapping
+  - [`tectonic.unwrapped`](./unwrapped.nix) i.e. this package, and
+  - [`tectonic.biber`](./biber.nix),
     which provides a compatible version of `biber`.
 */
 
@@ -13,7 +13,7 @@
   rustPlatform,
   darwin,
   fontconfig,
-  harfbuzz,
+  harfbuzzFull,
   openssl,
   pkg-config,
   icu,
@@ -60,7 +60,7 @@ rustPlatform.buildRustPackage rec {
     [
       icu
       fontconfig
-      harfbuzz
+      harfbuzzFull
       openssl
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin (
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7483be859124..f964d821db2e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2683,7 +2683,7 @@ with pkgs;
   beetsPackages = lib.recurseIntoAttrs (callPackage ../tools/audio/beets { });
   inherit (beetsPackages) beets beets-unstable;
 
-  biber-for-tectonic = callPackage ../by-name/te/tectonic/biber.nix { };
+  biber-for-tectonic = tectonic.biber;
 
   binlore = callPackage ../development/tools/analysis/binlore { };
 
@@ -10691,9 +10691,7 @@ with pkgs;
 
   tclap_1_4 = callPackage ../development/libraries/tclap/1.4.nix { };
 
-  tectonic-unwrapped = callPackage ../by-name/te/tectonic/unwrapped.nix {
-    harfbuzz = harfbuzzFull;
-  };
+  tectonic-unwrapped = tectonic.unwrapped;
 
   termbench-pro = callPackage ../by-name/te/termbench-pro/package.nix {
     stdenv = if stdenv.hostPlatform.isDarwin then llvmPackages_17.stdenv else stdenv;
