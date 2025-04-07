From: "Deathraymind" <deathraymind@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] adbforwarder: init at 1.4.0
Date: Mon, 07 Apr 2025 09:45:01 +0000
Message-ID: <396783.patch.5af202742b96@nixpkgs.nixlore.dev>
In-Reply-To: <396783@nixpkgs.nixlore.dev>
References: <396783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396783/commits/5af202742b96118156e0518365e8f52931257ff4
X-GitHub-Login: Deathraymind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adbforwarder/package.nix | 20 ++++----------------
 1 file changed, 4 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/ad/adbforwarder/package.nix b/pkgs/by-name/ad/adbforwarder/package.nix
index 799a1a11dc33..900f8b9f6e1d 100644
--- a/pkgs/by-name/ad/adbforwarder/package.nix
+++ b/pkgs/by-name/ad/adbforwarder/package.nix
@@ -6,8 +6,6 @@
   dotnet-runtime,
   autoPatchelfHook,
   zlib,
-  gcc-unwrapped,
-  lttng-ust,
   icu,
   openssl,
   android-tools,
@@ -19,7 +17,7 @@ stdenv.mkDerivation rec {
 
   src = fetchzip {
     url = "https://github.com/alvr-org/ADBForwarder/releases/download/v${version}/ADBForwarder-linux-x64.zip";
-    sha256 = "sha256-ECyaeFJbFceTDvKJLvdHC+ZJpugUN5k4p5IQbiNeZrk=";
+    hash = "sha256-ECyaeFJbFceTDvKJLvdHC+ZJpugUN5k4p5IQbiNeZrk=";
   };
 
   nativeBuildInputs = [
@@ -30,8 +28,6 @@ stdenv.mkDerivation rec {
   buildInputs = [
     dotnet-runtime
     zlib
-    gcc-unwrapped
-    lttng-ust
     icu
     openssl
     android-tools
@@ -42,16 +38,13 @@ stdenv.mkDerivation rec {
     android-tools
   ];
 
-  # Instruct autoPatchelfHook to ignore missing liblttng-ust.so.0.
   autoPatchelfIgnoreMissingDeps = [ "liblttng-ust.so.0" ];
 
-  sourceRoot = ".";
-
   installPhase = ''
     runHook preInstall
 
     mkdir -p $out/bin $out/share/${pname}
-    cp -r source/* $out/share/${pname}/
+    cp -r ./* $out/share/${pname}/
     chmod +x $out/share/${pname}/ADBForwarder
 
     # Create the platform-tools directory that the app expects
@@ -62,18 +55,13 @@ stdenv.mkDerivation rec {
 
     # Create a wrapper script in $out/bin which will be in PATH
     makeWrapper $out/share/${pname}/ADBForwarder $out/bin/adbforwarder \
-      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath buildInputs} \
-      --prefix PATH : ${lib.makeBinPath [ android-tools ]}
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath buildInputs}
 
     runHook postInstall
   '';
 
   meta = with lib; {
-    description = "ADB Forwarder for ALVR (Air Light VR)";
-    longDescription = ''
-      ADB Forwarder is a tool for ALVR that handles ADB connections to Android
-      VR headsets.
-    '';
+    description = "Handle ADB connections to Android VR headsets for ALVR";
     homepage = "https://github.com/alvr-org/ADBForwarder";
     license = licenses.mit;
     platforms = platforms.linux;
