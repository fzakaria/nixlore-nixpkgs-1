From: =?utf-8?q?Alexandru_Scvor=C8=9Bov?= <code@scvalex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tytools: 0.9.9 -> 0.9.8
Date: Fri, 07 Mar 2025 11:30:11 +0000
Message-ID: <387881.patch.1497e5b4226f@nixpkgs.nixlore.dev>
In-Reply-To: <387881@nixpkgs.nixlore.dev>
References: <387881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387881/commits/1497e5b4226f7dd1ddc8c6e7a47558831e7e4a31
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit c14ca4ae7f9468ae64bbe57546708830ab7a0ab9.
---
 pkgs/development/embedded/tytools/default.nix | 48 +++++--------------
 1 file changed, 12 insertions(+), 36 deletions(-)

diff --git a/pkgs/development/embedded/tytools/default.nix b/pkgs/development/embedded/tytools/default.nix
index 0d18346cf53a..76ff17c0b6fe 100644
--- a/pkgs/development/embedded/tytools/default.nix
+++ b/pkgs/development/embedded/tytools/default.nix
@@ -5,58 +5,34 @@
   cmake,
   pkg-config,
   wrapQtAppsHook,
-  qt6,
+  qtbase,
 }:
 
 stdenv.mkDerivation rec {
   pname = "tytools";
-  version = "0.9.9";
+  version = "0.9.8";
 
   src = fetchFromGitHub {
     owner = "Koromix";
-    repo = "rygel";
-    tag = "tytools/${version}";
-    hash = "sha256-nQZaNYOTkx79UC0RHencKIQFSYUnQ9resdmmWTmgQxA=";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-MKhh0ooDZI1Ks8vVuPRiHhpOqStetGaAhE2ulvBstxA=";
   };
 
   nativeBuildInputs = [
+    cmake
     pkg-config
-    qt6.wrapQtAppsHook
+    wrapQtAppsHook
   ];
-
   buildInputs = [
-    qt6.qtbase
+    qtbase
   ];
 
-  buildPhase = ''
-    runHook preBuild
-
-    ./bootstrap.sh
-    ./felix -p Fast tyuploader
-    ./felix -p Fast tycmd
-    ./felix -p Fast tycommander
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin $out/share/applications
-    cp bin/Fast/tyuploader $out/bin/
-    cp bin/Fast/tycmd $out/bin/
-    cp bin/Fast/tycommander $out/bin/
-    cp src/tytools/tycommander/tycommander_linux.desktop $out/share/applications/tycommander.desktop
-    cp src/tytools/tyuploader/tyuploader_linux.desktop $out/share/applications/tyuploader.desktop
-
-    runHook postInstall
-  '';
-
-  meta = {
+  meta = with lib; {
     description = "Collection of tools to manage Teensy boards";
     homepage = "https://koromix.dev/tytools";
-    license = lib.licenses.unlicense;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ ahuzik ];
+    license = licenses.unlicense;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ ahuzik ];
   };
 }
