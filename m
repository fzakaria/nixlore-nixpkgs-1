From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] tests.haskell.cabalSdist: avoid `lib.fileset`
Date: Wed, 01 Jan 2025 15:17:21 +0000
Message-ID: <369977.patch.12b236d05cc3@nixpkgs.nixlore.dev>
In-Reply-To: <369977@nixpkgs.nixlore.dev>
References: <369977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369977/commits/12b236d05cc3ab1612705f97db61ac6573ec8521
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f6cc18e0e46a4d3c9cace01eb698ac9c26cbed78)
---
 pkgs/test/haskell/cabalSdist/default.nix       | 18 +++---------------
 pkgs/test/haskell/cabalSdist/generated.nix     | 17 +++++++++++++++++
 .../haskell/cabalSdist/local/generated.nix     | 16 ----------------
 3 files changed, 20 insertions(+), 31 deletions(-)
 create mode 100644 pkgs/test/haskell/cabalSdist/generated.nix
 delete mode 100644 pkgs/test/haskell/cabalSdist/local/generated.nix

diff --git a/pkgs/test/haskell/cabalSdist/default.nix b/pkgs/test/haskell/cabalSdist/default.nix
index d9dc2bada6e2..147602126ded 100644
--- a/pkgs/test/haskell/cabalSdist/default.nix
+++ b/pkgs/test/haskell/cabalSdist/default.nix
@@ -6,18 +6,7 @@
 }:
 
 let
-  src = lib.fileset.toSource {
-    root = ./local;
-    fileset = lib.fileset.unions [
-      ./local/app
-      ./local/CHANGELOG.md
-      ./local/local.cabal
-    ];
-  };
-  # This prevents the source from depending on the formatting of the ./local/generated.nix file
-  localRaw = haskell.lib.compose.overrideSrc {
-    inherit src;
-  } (haskellPackages.callPackage ./local/generated.nix { });
+  localRaw = haskellPackages.callPackage ./generated.nix { };
 in
 lib.recurseIntoAttrs rec {
 
@@ -28,7 +17,6 @@ lib.recurseIntoAttrs rec {
 
   localFromCabalSdist = haskellPackages.buildFromCabalSdist localRaw;
 
-  # NOTE: ./local refers to the "./." path in `./local/generated.nix`.
   # This test makes sure that localHasNoDirectReference can actually fail if
   # it doesn't do anything. If this test fails, either the test setup was broken,
   # or Haskell packaging has changed the way `src` is treated in such a way that
@@ -39,7 +27,7 @@ lib.recurseIntoAttrs rec {
         drvPath = builtins.unsafeDiscardOutputDependency localRaw.drvPath;
       }
       ''
-        grep ${src} $drvPath >/dev/null
+        grep ${localRaw.src} $drvPath >/dev/null
         touch $out
       '';
 
@@ -49,7 +37,7 @@ lib.recurseIntoAttrs rec {
         drvPath = builtins.unsafeDiscardOutputDependency localFromCabalSdist.drvPath;
       }
       ''
-        grep -v ${src} $drvPath >/dev/null
+        grep -v ${localRaw.src} $drvPath >/dev/null
         touch $out
       '';
 }
diff --git a/pkgs/test/haskell/cabalSdist/generated.nix b/pkgs/test/haskell/cabalSdist/generated.nix
new file mode 100644
index 000000000000..0cf12d6d565d
--- /dev/null
+++ b/pkgs/test/haskell/cabalSdist/generated.nix
@@ -0,0 +1,17 @@
+# nix run ../../../../..#cabal2nix -- ./local
+{
+  mkDerivation,
+  base,
+  lib,
+}:
+mkDerivation {
+  pname = "local";
+  version = "0.1.0.0";
+  src = ./local;
+  isLibrary = false;
+  isExecutable = true;
+  executableHaskellDepends = [ base ];
+  description = "Nixpkgs test case";
+  license = lib.licenses.mit;
+  mainProgram = "local";
+}
diff --git a/pkgs/test/haskell/cabalSdist/local/generated.nix b/pkgs/test/haskell/cabalSdist/local/generated.nix
deleted file mode 100644
index f0f52a03e0d0..000000000000
--- a/pkgs/test/haskell/cabalSdist/local/generated.nix
+++ /dev/null
@@ -1,16 +0,0 @@
-# nix run ../../../../..#cabal2nix -- ./.
-{
-  mkDerivation,
-  base,
-  lib,
-}:
-mkDerivation {
-  pname = "local";
-  version = "0.1.0.0";
-  src = ./.; # also referred to as ./local in the test; these are the same path constants
-  isLibrary = false;
-  isExecutable = true;
-  executableHaskellDepends = [ base ];
-  description = "Nixpkgs test case";
-  license = lib.licenses.mit;
-}
