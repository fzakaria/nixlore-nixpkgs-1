From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] lomiri.morph-browser: Add mesa.llvmpipeHook, re-allow affected test(s)
Date: Tue, 31 Dec 2024 00:14:57 +0000
Message-ID: <369525.patch.610ec2c78b04@nixpkgs.nixlore.dev>
In-Reply-To: <369525@nixpkgs.nixlore.dev>
References: <369525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369525/commits/610ec2c78b0473065628ee36feec9c63425ea2ec
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lomiri/applications/morph-browser/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/lomiri/applications/morph-browser/default.nix b/pkgs/desktops/lomiri/applications/morph-browser/default.nix
index 40646d439901..dd1390ce5475 100644
--- a/pkgs/desktops/lomiri/applications/morph-browser/default.nix
+++ b/pkgs/desktops/lomiri/applications/morph-browser/default.nix
@@ -12,6 +12,7 @@
   lomiri-content-hub,
   lomiri-ui-extras,
   lomiri-ui-toolkit,
+  mesa,
   pkg-config,
   qqc2-suru-style,
   qtbase,
@@ -90,6 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeCheckInputs = [
+    mesa.llvmpipeHook # ShapeMaterial needs an OpenGL context: https://gitlab.com/ubports/development/core/lomiri-ui-toolkit/-/issues/35
     xvfb-run
   ];
 
@@ -102,9 +104,6 @@ stdenv.mkDerivation (finalAttrs: {
           lib.concatStringsSep "|" [
             # Don't care about linter failures
             "^flake8"
-
-            # Runs into ShapeMaterial codepath in lomiri-ui-toolkit which needs OpenGL, see LUITK for details
-            "^tst_QmlTests"
           ]
         })")
       ]
