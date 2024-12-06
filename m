From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] jamulus: refactor
Date: Fri, 06 Dec 2024 15:37:31 +0000
Message-ID: <362464.patch.edde220e3347@nixpkgs.nixlore.dev>
In-Reply-To: <362464@nixpkgs.nixlore.dev>
References: <362464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362464/commits/edde220e33472926173ab77fc402452e1e1bf8b0
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/jamulus/default.nix | 18 +++++++-----------
 pkgs/top-level/all-packages.nix             |  2 +-
 2 files changed, 8 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/audio/jamulus/default.nix b/pkgs/applications/audio/jamulus/default.nix
index d5b54f04bf2e..1fd14bf67191 100644
--- a/pkgs/applications/audio/jamulus/default.nix
+++ b/pkgs/applications/audio/jamulus/default.nix
@@ -3,11 +3,7 @@
   lib,
   fetchFromGitHub,
   pkg-config,
-  qtscript,
-  qmake,
-  qtbase,
-  qtmultimedia,
-  qtdeclarative,
+  libsForQt5,
   libjack2,
 }:
 mkDerivation rec {
@@ -23,14 +19,14 @@ mkDerivation rec {
 
   nativeBuildInputs = [
     pkg-config
-    qmake
+    libsForQt5.qmake
   ];
 
   buildInputs = [
-    qtscript
-    qtbase
-    qtmultimedia
-    qtdeclarative
+    libsForQt5.qtscript
+    libsForQt5.qtbase
+    libsForQt5.qtmultimedia
+    libsForQt5.qtdeclarative
     libjack2
   ];
 
@@ -39,7 +35,7 @@ mkDerivation rec {
   meta = {
     description = "Enables musicians to perform real-time jam sessions over the internet";
     longDescription = "You also need to enable JACK and should enable several real-time optimizations. See project website for details";
-    homepage = "https://github.com/corrados/jamulus/wiki";
+    homepage = "https://github.com/corrados/jamulus";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
     mainProgram = "jamulus";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 88a8cd0f6f70..5fbfba2edbf5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3807,7 +3807,7 @@ with pkgs;
 
   iaito = libsForQt5.callPackage ../tools/security/iaito { };
 
-  jamulus = libsForQt5.callPackage ../applications/audio/jamulus { };
+  jamulus = callPackage ../applications/audio/jamulus { };
 
   icemon = libsForQt5.callPackage ../applications/networking/icemon { };
 
