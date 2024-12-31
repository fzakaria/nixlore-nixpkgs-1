From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] lomiri.lomiri-ui-extras: Add mesa.llvmpipeHook, re-allow affected test(s)
Date: Tue, 31 Dec 2024 00:14:54 +0000
Message-ID: <369525.patch.03ca02521826@nixpkgs.nixlore.dev>
In-Reply-To: <369525@nixpkgs.nixlore.dev>
References: <369525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369525/commits/03ca0252182609385650cf6e66d680d20d221f7b
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lomiri/qml/lomiri-ui-extras/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/lomiri/qml/lomiri-ui-extras/default.nix b/pkgs/desktops/lomiri/qml/lomiri-ui-extras/default.nix
index b76ec5eca94f..800163372b0a 100644
--- a/pkgs/desktops/lomiri/qml/lomiri-ui-extras/default.nix
+++ b/pkgs/desktops/lomiri/qml/lomiri-ui-extras/default.nix
@@ -8,6 +8,7 @@
   cups,
   exiv2,
   lomiri-ui-toolkit,
+  mesa,
   pam,
   pkg-config,
   qtbase,
@@ -48,6 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeCheckInputs = [
+    mesa.llvmpipeHook # ShapeMaterial needs an OpenGL context: https://gitlab.com/ubports/development/core/lomiri-ui-toolkit/-/issues/35
     qtdeclarative # qmltestrunner
     xvfb-run
   ];
@@ -66,8 +68,6 @@ stdenv.mkDerivation (finalAttrs: {
         "-E"
         (lib.strings.escapeShellArg "(${
           lib.concatStringsSep "|" [
-            # tst_busy_indicator runs into a codepath in lomiri-ui-toolkit that expects a working GL context
-            "^tst_busy_indicator"
             # Photo & PhotoImageProvider Randomly fail, unsure why
             "^tst_PhotoEditorPhoto"
           ]
