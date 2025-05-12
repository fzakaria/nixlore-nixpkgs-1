From: "Tert0" <tert0byte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] mcpelauncher-{client,ui-qt}: 1.2.0-qt6 -> 1.3.0-qt6
Date: Mon, 12 May 2025 22:00:28 +0000
Message-ID: <406591.patch.4de1e6816f76@nixpkgs.nixlore.dev>
In-Reply-To: <406591@nixpkgs.nixlore.dev>
References: <406591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406591/commits/4de1e6816f76f11a3d509542c48f9b97a3ce4ed5
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 11f8d162a742de88871d2c24e1fbb4c249f490db)
---
 pkgs/by-name/mc/mcpelauncher-client/package.nix |  4 ++--
 pkgs/by-name/mc/mcpelauncher-ui-qt/package.nix  | 13 +------------
 2 files changed, 3 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/mc/mcpelauncher-client/package.nix b/pkgs/by-name/mc/mcpelauncher-client/package.nix
index 0c2efbb4a994..17e705fcd8d3 100644
--- a/pkgs/by-name/mc/mcpelauncher-client/package.nix
+++ b/pkgs/by-name/mc/mcpelauncher-client/package.nix
@@ -25,7 +25,7 @@
 # Bionic libc part doesn't compile with GCC
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "mcpelauncher-client";
-  version = "1.2.0-qt6";
+  version = "1.3.0-qt6";
 
   # NOTE: check mcpelauncher-ui-qt when updating
   src = fetchFromGitHub {
@@ -33,7 +33,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     repo = "mcpelauncher-manifest";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-SyIiBUZCGcV4NFD7IcQv8YdRkDGhkBeqE0qVsKp+44Y=";
+    hash = "sha256-/I6hCnRSFHX30Gd0jErx5Uy/o8JCdYexsMRDKMUOWWI=";
   };
 
   patches = [ ./dont_download_glfw_client.patch ];
diff --git a/pkgs/by-name/mc/mcpelauncher-ui-qt/package.nix b/pkgs/by-name/mc/mcpelauncher-ui-qt/package.nix
index d0c0241be79d..39ccb25196d6 100644
--- a/pkgs/by-name/mc/mcpelauncher-ui-qt/package.nix
+++ b/pkgs/by-name/mc/mcpelauncher-ui-qt/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   mcpelauncher-client,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   pkg-config,
   zlib,
@@ -23,21 +22,11 @@ stdenv.mkDerivation (finalAttrs: {
     repo = "mcpelauncher-ui-manifest";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-333PwfBWhdfJSi1XrJNHidMYZrzSReb8s4VxBASFQ6Q=";
+    hash = "sha256-OvzdXr2Q7PHonaQ+y3VeAODCCVWBwuSCgUW3GghA1Ys=";
   };
 
   patches = [
     ./dont_download_glfw_ui.patch
-    # Qt 6.9 no longer implicitly converts non-char types (such as booleans) to
-    # construct a QChar. This leads to a build failure with Qt 6.9. Upstream
-    # has merged a patch, but has not yet formalized it through a release, so
-    # we must fetch it manually. Remove this fetch on the next point release.
-    (fetchpatch {
-      url = "https://github.com/minecraft-linux/mcpelauncher-ui-qt/commit/0526b1fd6234d84f63b216bf0797463f41d2bea0.diff";
-      hash = "sha256-vL5iqbs50qVh4BKDxTOpCwFQWO2gLeqrVLfnpeB6Yp8=";
-      stripLen = 1;
-      extraPrefix = "mcpelauncher-ui-qt/";
-    })
   ];
 
   nativeBuildInputs = [
