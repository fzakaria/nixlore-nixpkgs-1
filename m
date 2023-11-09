From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt5.wrapQtAppsHook: go back to buildPackages.makeBinaryWrapper
Date: Thu, 09 Nov 2023 02:13:40 +0000
Message-ID: <266375.patch.60b5f5d593c2@nixpkgs.nixlore.dev>
In-Reply-To: <266375@nixpkgs.nixlore.dev>
References: <266375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266375/commits/60b5f5d593c2c0c40d70f573f3aa2c427773bd3d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes pkgsCross.aarch64-multiplatform.zbar
---
 pkgs/development/libraries/qt-5/5.15/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
index df60188800ab..5164044dae10 100644
--- a/pkgs/development/libraries/qt-5/5.15/default.nix
+++ b/pkgs/development/libraries/qt-5/5.15/default.nix
@@ -322,9 +322,9 @@ let
         };
       } ../hooks/qmake-hook.sh) { };
 
-      wrapQtAppsHook = callPackage ({ makeBinaryWrapper, qtbase, qtwayland }: makeSetupHook {
+      wrapQtAppsHook = callPackage ({ buildPackages, makeBinaryWrapper, qtbase, qtwayland }: makeSetupHook {
         name = "wrap-qt5-apps-hook";
-        propagatedBuildInputs = [ qtbase.dev makeBinaryWrapper ]
+        propagatedBuildInputs = [ qtbase.dev buildPackages.makeBinaryWrapper ]
           ++ lib.optional stdenv.isLinux qtwayland.dev;
       } ../hooks/wrap-qt-apps-hook.sh) { };
     };
