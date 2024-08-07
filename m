From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] qt6.wrapQtAppsHook: add qtbase and qtwayland to propagatedBuildInputs
Date: Wed, 07 Aug 2024 14:54:53 +0000
Message-ID: <333012.patch.d1c413f00af3@nixpkgs.nixlore.dev>
In-Reply-To: <333012@nixpkgs.nixlore.dev>
References: <333012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333012/commits/d1c413f00af388efce36f2dd466e4935b2870e77
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qtwayland client side is the wayland platform plugin, provides a way to run Qt applications as Wayland clients
without this, Qt applications only work on x11/xwayland
---
 pkgs/development/libraries/qt-6/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/default.nix b/pkgs/development/libraries/qt-6/default.nix
index 83f9268624cc..d3a395f9e5be 100644
--- a/pkgs/development/libraries/qt-6/default.nix
+++ b/pkgs/development/libraries/qt-6/default.nix
@@ -178,10 +178,11 @@ let
       };
 
       wrapQtAppsHook = callPackage
-        ({ makeBinaryWrapper }: makeSetupHook
+        ({ makeBinaryWrapper, qtbase, qtwayland }: makeSetupHook
           {
             name = "wrap-qt6-apps-hook";
-            propagatedBuildInputs = [ makeBinaryWrapper ];
+            propagatedBuildInputs = [ qtbase.dev makeBinaryWrapper ]
+              ++ lib.optional stdenv.isLinux qtwayland.dev;
           } ./hooks/wrap-qt-apps-hook.sh)
         { };
 
