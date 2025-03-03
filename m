From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tonelib-jam: 4.7.8 -> 4.8.7
Date: Mon, 03 Mar 2025 10:12:20 +0000
Message-ID: <386664.patch.4b907920036d@nixpkgs.nixlore.dev>
In-Reply-To: <386664@nixpkgs.nixlore.dev>
References: <386664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386664/commits/4b907920036d2e41f8e9d7b4c81174693780eec0
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tonelib-jam/package.nix | 25 ++++++++++++++-----------
 1 file changed, 14 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/to/tonelib-jam/package.nix b/pkgs/by-name/to/tonelib-jam/package.nix
index 9b57192f1e52..09dd095d4c3d 100644
--- a/pkgs/by-name/to/tonelib-jam/package.nix
+++ b/pkgs/by-name/to/tonelib-jam/package.nix
@@ -17,11 +17,11 @@
 
 stdenv.mkDerivation rec {
   pname = "tonelib-jam";
-  version = "4.7.8";
+  version = "4.8.7";
 
   src = fetchurl {
-    url = "https://tonelib.net/download/221222/ToneLib-Jam-amd64.deb";
-    sha256 = "sha256-c6At2lRPngQPpE7O+VY/Hsfw+QfIb3COIuHfbqqIEuM=";
+    url = "https://tonelib.vip/download/24-10-24/ToneLib-Jam-amd64.deb";
+    hash = "sha256-qBCEaV9uw6HHJYK+8AK+JYQK375cY0Ae3gxiQ0+sAg4=";
   };
 
   nativeBuildInputs = [
@@ -45,19 +45,22 @@ stdenv.mkDerivation rec {
     libjack2
   ];
 
-  unpackCmd = "dpkg -x $curSrc source";
-
   installPhase = ''
-    mv usr $out
-    substituteInPlace $out/share/applications/ToneLib-Jam.desktop --replace /usr/ $out/
+    runHook preInstall
+
+    cp -r usr $out
+    substituteInPlace $out/share/applications/ToneLib-Jam.desktop \
+      --replace-fail "/usr/" "$out/"
+
+    runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "ToneLib Jam – the learning and practice software for guitar players";
     homepage = "https://tonelib.net/";
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    license = licenses.unfree;
-    maintainers = with maintainers; [ dan4ik605743 ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ dan4ik605743 ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "ToneLib-Jam";
   };
