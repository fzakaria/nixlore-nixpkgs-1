From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] lomiri.lomiri-download-manager: Enable qdoc docs
Date: Thu, 31 Oct 2024 13:08:00 +0000
Message-ID: <352601.patch.e0d5bd98ffbc@nixpkgs.nixlore.dev>
In-Reply-To: <352601@nixpkgs.nixlore.dev>
References: <352601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352601/commits/e0d5bd98ffbcead17660720baa782ceead262455
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lomiri/services/lomiri-download-manager/default.nix      | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/lomiri/services/lomiri-download-manager/default.nix b/pkgs/desktops/lomiri/services/lomiri-download-manager/default.nix
index 6174bd9c54b0..b666b37d1e29 100644
--- a/pkgs/desktops/lomiri/services/lomiri-download-manager/default.nix
+++ b/pkgs/desktops/lomiri/services/lomiri-download-manager/default.nix
@@ -9,8 +9,7 @@
 , cmake-extras
 , dbus
 , dbus-test-runner
-# Needs qdoc, https://github.com/NixOS/nixpkgs/pull/245379
-, withDocumentation ? false
+, withDocumentation ? true
 , doxygen
 , glog
 , graphviz
@@ -20,6 +19,7 @@
 , python3
 , qtbase
 , qtdeclarative
+, qttools
 , validatePkgConfig
 , wrapQtAppsHook
 , xvfb-run
@@ -77,6 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
   ] ++ lib.optionals withDocumentation [
     doxygen
     graphviz
+    qttools # qdoc
   ];
 
   buildInputs = [
