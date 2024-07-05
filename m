From: "Quentin Frey" <51170829+Limosine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vnote: 3.17.0 -> 3.18.0
Date: Fri, 05 Jul 2024 20:07:14 +0000
Message-ID: <324890.patch.5e2a31c2f67e@nixpkgs.nixlore.dev>
In-Reply-To: <324890@nixpkgs.nixlore.dev>
References: <324890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324890/commits/5e2a31c2f67eb37ff87195e9f38b4ed8fa9050b8
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 475d0d445873ae1a3ff32ed793c461d75a585ddf)
---
 pkgs/applications/office/vnote/default.nix | 18 ++++++++++++------
 pkgs/top-level/all-packages.nix            |  2 +-
 2 files changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/office/vnote/default.nix b/pkgs/applications/office/vnote/default.nix
index 4394a58bdb3e..35fe79a57a27 100644
--- a/pkgs/applications/office/vnote/default.nix
+++ b/pkgs/applications/office/vnote/default.nix
@@ -1,34 +1,40 @@
 { lib
 , stdenv
 , fetchFromGitHub
-, qmake
+, cmake
 , qtbase
 , qtwebengine
-, qtx11extras
+, qtsvg
+, qttools
+, qt5compat
+, qtwayland
 , wrapQtAppsHook
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vnote";
-  version = "3.17.0";
+  version = "3.18.0";
 
   src = fetchFromGitHub {
     owner = "vnotex";
     repo = "vnote";
     rev = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-NUVu6tKXrrwAoT4BgxX05mmGSC9yx20lwvXzd4y19Zs=";
+    hash = "sha256-OpQjMngSEnmtTMLXLllDlIzucdSLSqdFU4ZtPb7ytvQ=";
   };
 
   nativeBuildInputs = [
-    qmake
+    cmake
     wrapQtAppsHook
   ];
 
   buildInputs = [
     qtbase
     qtwebengine
-    qtx11extras
+    qtsvg
+    qttools
+    qt5compat
+    qtwayland
   ];
 
   meta = {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6c96eef29fd9..df2502b35173 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -40185,7 +40185,7 @@ with pkgs;
     buildGoModule = buildGo122Module;
   };
 
-  vnote = libsForQt5.callPackage ../applications/office/vnote { };
+  vnote = qt6Packages.callPackage ../applications/office/vnote { };
 
   sshportal = callPackage ../servers/sshportal { };
 
