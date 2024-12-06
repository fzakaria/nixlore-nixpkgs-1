From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] jamulus: format
Date: Fri, 06 Dec 2024 15:37:30 +0000
Message-ID: <362464.patch.abf1b2d97623@nixpkgs.nixlore.dev>
In-Reply-To: <362464@nixpkgs.nixlore.dev>
References: <362464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362464/commits/abf1b2d976231d59131ab3213a0059589c292937
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/jamulus/default.nix | 33 ++++++++++++---------
 1 file changed, 19 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/audio/jamulus/default.nix b/pkgs/applications/audio/jamulus/default.nix
index 8ad35f34f7ea..d5b54f04bf2e 100644
--- a/pkgs/applications/audio/jamulus/default.nix
+++ b/pkgs/applications/audio/jamulus/default.nix
@@ -1,26 +1,31 @@
-{ mkDerivation
-, lib
-, fetchFromGitHub
-, pkg-config
-, qtscript
-, qmake
-, qtbase
-, qtmultimedia
-, qtdeclarative
-, libjack2
+{
+  mkDerivation,
+  lib,
+  fetchFromGitHub,
+  pkg-config,
+  qtscript,
+  qmake,
+  qtbase,
+  qtmultimedia,
+  qtdeclarative,
+  libjack2,
 }:
-
 mkDerivation rec {
   pname = "jamulus";
   version = "3.10.0";
+
   src = fetchFromGitHub {
     owner = "jamulussoftware";
     repo = "jamulus";
-    rev = "r${lib.replaceStrings [ "." ] [ "_" ] version}";
+    tag = "r${lib.replaceStrings [ "." ] [ "_" ] version}";
     hash = "sha256-uqBre1Hcdmmifm/gii3MlP9LiAovQVsAaPZTmVm1nnM=";
   };
 
-  nativeBuildInputs = [ pkg-config qmake ];
+  nativeBuildInputs = [
+    pkg-config
+    qmake
+  ];
+
   buildInputs = [
     qtscript
     qtbase
@@ -38,6 +43,6 @@ mkDerivation rec {
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
     mainProgram = "jamulus";
-    maintainers = [ lib.maintainers.seb314 ];
+    maintainers = with lib.maintainers; [ seb314 ];
   };
 }
