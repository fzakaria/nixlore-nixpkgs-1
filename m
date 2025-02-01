From: "hellwolf" <hellwolf@freehell.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] owncloud-client: 5.3.1 -> 5.3.2
Date: Sat, 01 Feb 2025 14:08:54 +0000
Message-ID: <378553.patch.a9c69c0691f2@nixpkgs.nixlore.dev>
In-Reply-To: <378553@nixpkgs.nixlore.dev>
References: <378553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378553/commits/a9c69c0691f2a3ec9d469cba7e9e91c9b56fd134
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ow/owncloud-client/package.nix | 22 ++++++++++++---------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ow/owncloud-client/package.nix b/pkgs/by-name/ow/owncloud-client/package.nix
index b903a944b11a..1ff93232c75a 100644
--- a/pkgs/by-name/ow/owncloud-client/package.nix
+++ b/pkgs/by-name/ow/owncloud-client/package.nix
@@ -2,45 +2,47 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  nix-update-script,
+  qt6Packages,
+  # nativeBuildInputs
   pkg-config,
   cmake,
   extra-cmake-modules,
-  qt6,
-  qt6Packages,
+  # buildInputs
   sqlite,
   libsecret,
   libre-graph-api-cpp-qt-client,
   kdsingleapplication,
-  # darwin only:
+  ## darwin only
   libinotify-kqueue,
   sparkleshare,
 }:
 
 stdenv.mkDerivation rec {
   pname = "owncloud-client";
-  version = "5.3.1";
+  version = "5.3.2";
 
   src = fetchFromGitHub {
     owner = "owncloud";
     repo = "client";
     tag = "v${version}";
-    hash = "sha256-ot+2hxipeZ5eI6nPJ8XGE8gFMNQoblUq+koAFZpZDv4=";
+    hash = "sha256-HEnjtedmdNJTpc/PmEyoEsLGUydFkVF3UAsSdzQ4L1Q=";
   };
 
   nativeBuildInputs = [
     pkg-config
     cmake
     extra-cmake-modules
-    qt6.qttools
-    qt6.wrapQtAppsHook
+    qt6Packages.qttools
+    qt6Packages.wrapQtAppsHook
   ];
 
   buildInputs =
     [
       sqlite
       libsecret
-      qt6.qtbase
-      qt6.qtsvg # Needed for the systray icon
+      qt6Packages.qtbase
+      qt6Packages.qtsvg # Needed for the systray icon
       qt6Packages.qtkeychain
       libre-graph-api-cpp-qt-client
       kdsingleapplication
@@ -50,6 +52,8 @@ stdenv.mkDerivation rec {
       sparkleshare
     ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "Synchronise your ownCloud with your computer using this desktop client";
     homepage = "https://owncloud.org";
