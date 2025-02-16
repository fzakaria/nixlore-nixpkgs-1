From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] biber-for-tectonic: move to pkgs/by-name
Date: Sun, 16 Feb 2025 08:55:21 +0000
Message-ID: <382520.patch.1d4d82c19bdf@nixpkgs.nixlore.dev>
In-Reply-To: <382520@nixpkgs.nixlore.dev>
References: <382520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382520/commits/1d4d82c19bdfb56d5815e958faaae682d273332b
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/bi/biber-for-tectonic/package.nix | 60 +++++++++++++++++++
 pkgs/tools/typesetting/tectonic/biber.nix     | 60 -------------------
 pkgs/tools/typesetting/tectonic/default.nix   |  2 +-
 pkgs/top-level/all-packages.nix               |  2 -
 4 files changed, 61 insertions(+), 63 deletions(-)
 create mode 100644 pkgs/by-name/bi/biber-for-tectonic/package.nix
 delete mode 100644 pkgs/tools/typesetting/tectonic/biber.nix

diff --git a/pkgs/by-name/bi/biber-for-tectonic/package.nix b/pkgs/by-name/bi/biber-for-tectonic/package.nix
new file mode 100644
index 000000000000..baa7b05aeda7
--- /dev/null
+++ b/pkgs/by-name/bi/biber-for-tectonic/package.nix
@@ -0,0 +1,60 @@
+/*
+  This package, `biber-for-tectonic`, provides a compatible version of `biber`
+  as an optional runtime dependency of `tectonic`.
+
+  The development of tectonic is slowing down recently, such that its `biber`
+  dependency has been lagging behind the one in the nixpkgs `texlive` bundle.
+  See:
+
+  https://github.com/tectonic-typesetting/tectonic/discussions/1122
+
+  It is now feasible to track the biber dependency in nixpkgs, as the
+  version bump is not very frequent, and it would provide a more complete
+  user experience of tectonic in nixpkgs.
+*/
+
+{
+  lib,
+  fetchFromGitHub,
+  fetchpatch,
+  biber,
+}:
+
+let
+  version = "2.17";
+in
+(biber.override {
+  /*
+    It is necessary to first override the `version` data here, which is
+    passed to `buildPerlModule`, and then to `mkDerivation`.
+
+    If we simply do `biber.overrideAttrs` the resulting package `name`
+    would be incorrect, since it has already been preprocessed by
+    `buildPerlModule`.
+  */
+  texlive.pkgs.biber.texsource = {
+    inherit version;
+    inherit (biber) pname meta;
+  };
+}).overrideAttrs
+  (prevAttrs: {
+    src = fetchFromGitHub {
+      owner = "plk";
+      repo = "biber";
+      rev = "v${version}";
+      hash = "sha256-Tt2sN2b2NGxcWyZDj5uXNGC8phJwFRiyH72n3yhFCi0=";
+    };
+    patches = [
+      # Perl>=5.36.0 compatibility
+      (fetchpatch {
+        url = "https://patch-diff.githubusercontent.com/raw/plk/biber/pull/411.patch";
+        hash = "sha256-osgldRVfe3jnMSOMnAMQSB0Ymc1s7J6KtM2ig3c93SE=";
+      })
+    ];
+    meta = prevAttrs.meta // {
+      maintainers = with lib.maintainers; [
+        doronbehar
+        bryango
+      ];
+    };
+  })
diff --git a/pkgs/tools/typesetting/tectonic/biber.nix b/pkgs/tools/typesetting/tectonic/biber.nix
deleted file mode 100644
index baa7b05aeda7..000000000000
--- a/pkgs/tools/typesetting/tectonic/biber.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-/*
-  This package, `biber-for-tectonic`, provides a compatible version of `biber`
-  as an optional runtime dependency of `tectonic`.
-
-  The development of tectonic is slowing down recently, such that its `biber`
-  dependency has been lagging behind the one in the nixpkgs `texlive` bundle.
-  See:
-
-  https://github.com/tectonic-typesetting/tectonic/discussions/1122
-
-  It is now feasible to track the biber dependency in nixpkgs, as the
-  version bump is not very frequent, and it would provide a more complete
-  user experience of tectonic in nixpkgs.
-*/
-
-{
-  lib,
-  fetchFromGitHub,
-  fetchpatch,
-  biber,
-}:
-
-let
-  version = "2.17";
-in
-(biber.override {
-  /*
-    It is necessary to first override the `version` data here, which is
-    passed to `buildPerlModule`, and then to `mkDerivation`.
-
-    If we simply do `biber.overrideAttrs` the resulting package `name`
-    would be incorrect, since it has already been preprocessed by
-    `buildPerlModule`.
-  */
-  texlive.pkgs.biber.texsource = {
-    inherit version;
-    inherit (biber) pname meta;
-  };
-}).overrideAttrs
-  (prevAttrs: {
-    src = fetchFromGitHub {
-      owner = "plk";
-      repo = "biber";
-      rev = "v${version}";
-      hash = "sha256-Tt2sN2b2NGxcWyZDj5uXNGC8phJwFRiyH72n3yhFCi0=";
-    };
-    patches = [
-      # Perl>=5.36.0 compatibility
-      (fetchpatch {
-        url = "https://patch-diff.githubusercontent.com/raw/plk/biber/pull/411.patch";
-        hash = "sha256-osgldRVfe3jnMSOMnAMQSB0Ymc1s7J6KtM2ig3c93SE=";
-      })
-    ];
-    meta = prevAttrs.meta // {
-      maintainers = with lib.maintainers; [
-        doronbehar
-        bryango
-      ];
-    };
-  })
diff --git a/pkgs/tools/typesetting/tectonic/default.nix b/pkgs/tools/typesetting/tectonic/default.nix
index 92d3fa34f134..dee6f4d59ea1 100644
--- a/pkgs/tools/typesetting/tectonic/default.nix
+++ b/pkgs/tools/typesetting/tectonic/default.nix
@@ -2,7 +2,7 @@
   This file provides the `tectonic-unwrapped` package. On the other hand,
   the `tectonic` package is defined in `../tectonic/package.nix`, by wrapping
   - [`tectonic-unwrapped`](./default.nix) i.e. this package, and
-  - [`biber-for-tectonic`](./biber.nix),
+  - [`biber-for-tectonic`](../../bi/biber-for-tectonic/package.nix),
     which provides a compatible version of `biber`.
 */
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 923f605b6edb..ceb62d3cca09 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2677,8 +2677,6 @@ with pkgs;
   beetsPackages = lib.recurseIntoAttrs (callPackage ../tools/audio/beets { });
   inherit (beetsPackages) beets beets-unstable;
 
-  biber-for-tectonic = callPackage ../tools/typesetting/tectonic/biber.nix { };
-
   binlore = callPackage ../development/tools/analysis/binlore { };
 
   birdfont = callPackage ../tools/misc/birdfont { };
