From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] qt6.wrapQtAppsNoGuiHook: init
Date: Wed, 07 Aug 2024 14:54:54 +0000
Message-ID: <333012.patch.d5e2e77369bb@nixpkgs.nixlore.dev>
In-Reply-To: <333012@nixpkgs.nixlore.dev>
References: <333012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333012/commits/d5e2e77369bb41e89dcceccbf5a3fad1ca61cb25
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unlike wrapQtAppsHook, wrapQtAppsNoGuiHook does not propagate qtbase or qtwayland,
to reduce closure size for CLI or other non-GUI applications.

Co-authored-by: eclairevoyant <contactmeongithubinstead@proton.me>
---
 pkgs/development/libraries/qt-6/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/default.nix b/pkgs/development/libraries/qt-6/default.nix
index d3a395f9e5be..da22d4610132 100644
--- a/pkgs/development/libraries/qt-6/default.nix
+++ b/pkgs/development/libraries/qt-6/default.nix
@@ -186,6 +186,14 @@ let
           } ./hooks/wrap-qt-apps-hook.sh)
         { };
 
+      wrapQtAppsNoGuiHook = callPackage
+        ({ makeBinaryWrapper }: makeSetupHook
+          {
+            name = "wrap-qt6-apps-no-gui-hook";
+            propagatedBuildInputs = [ makeBinaryWrapper ];
+          } ./hooks/wrap-qt-apps-hook.sh)
+        { };
+
       qmake = callPackage
         ({ qtbase }: makeSetupHook
           {
