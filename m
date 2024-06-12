From: "Samuel Hierholzer (Adfinis AG)" <samuel.hierholzer@adfinis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fix: remove oama from top-level
Date: Wed, 12 Jun 2024 08:06:29 +0000
Message-ID: <319267.patch.e0be2851b7d3@nixpkgs.nixlore.dev>
In-Reply-To: <319267@nixpkgs.nixlore.dev>
References: <319267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319267/commits/e0be2851b7d323064db2b469ba117784b14ed7d6
X-GitHub-Login: Melkor333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oa/oama/package.nix | 36 ++++++++++----------------------
 pkgs/top-level/all-packages.nix  |  7 -------
 2 files changed, 11 insertions(+), 32 deletions(-)

diff --git a/pkgs/by-name/oa/oama/package.nix b/pkgs/by-name/oa/oama/package.nix
index aa73ad9aeeeb..32e2ad210fb9 100644
--- a/pkgs/by-name/oa/oama/package.nix
+++ b/pkgs/by-name/oa/oama/package.nix
@@ -1,29 +1,15 @@
-{ mkDerivation
-, lib
+{ lib
 , fetchFromGitHub
-, aeson
-, base
-, bytestring
-, containers
-, directory
-, hsyslog
-, http-conduit
-, http2
-, network-uri
-, optparse-applicative
-, pretty-simple
-, process
-, string-qq
-, strings
-, text
-, time
-, unix
-, utf8-string
-, twain
-, warp
-, yaml
+, haskellPackages
 }:
-mkDerivation rec {
+# Redirect http2 & warp. needs to be done that way as deps are somehow inherited
+let
+  redirectedHaskellPackages = haskellPackages.extend (final: prev: {
+    http2 = prev.http2_3_0_3;
+    warp = prev.warp_3_3_30;
+  });
+in
+haskellPackages.mkDerivation rec {
   pname = "oama";
   version = "0.13.3";
 
@@ -36,7 +22,7 @@ mkDerivation rec {
 
   isLibrary = false;
   isExecutable = true;
-  executableHaskellDepends = [
+  executableHaskellDepends = with redirectedHaskellPackages; [
     aeson
     base
     bytestring
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cf65364ad2a8..9e7b4a1458b7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1962,13 +1962,6 @@ with pkgs;
     inherit (darwin.apple_sdk_11_0.frameworks) Security;
   };
 
-  oama = (haskellPackages.callPackage ../by-name/oa/oama/package.nix { }).overrideScope (final: prev: {
-    # Dependency twain requires an older version of http2, and we cannot mix
-    # versions of transitive dependencies.
-    http2 = final.http2_3_0_3;
-    warp = final.warp_3_3_30;
-  });
-
   ocs-url = libsForQt5.callPackage ../tools/misc/ocs-url { };
 
   openbugs = pkgsi686Linux.callPackage ../applications/science/machine-learning/openbugs { };
