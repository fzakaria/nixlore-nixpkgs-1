From: "Sepandar" <sepandar24@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] updated photonvision to version 2025.2.1
Date: Wed, 12 Mar 2025 07:28:47 +0000
Message-ID: <389159.patch.aa7464ae5593@nixpkgs.nixlore.dev>
In-Reply-To: <389159@nixpkgs.nixlore.dev>
References: <389159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389159/commits/aa7464ae5593c1e78a18d4c9ded53083c5ce84ca
X-GitHub-Login: flashrun24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/photonvision/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ph/photonvision/package.nix b/pkgs/by-name/ph/photonvision/package.nix
index b5953459d422..7ab5dc237b68 100644
--- a/pkgs/by-name/ph/photonvision/package.nix
+++ b/pkgs/by-name/ph/photonvision/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   makeWrapper,
-  temurin-jre-bin-11,
+  temurin-jre-bin-17,
   bash,
   suitesparse,
   nixosTests,
@@ -11,17 +11,17 @@
 
 stdenv.mkDerivation rec {
   pname = "photonvision";
-  version = "2024.3.1";
+  version = "2025.2.1";
 
   src =
     {
       "x86_64-linux" = fetchurl {
         url = "https://github.com/PhotonVision/photonvision/releases/download/v${version}/photonvision-v${version}-linuxx64.jar";
-        hash = "sha256-t9drkGFA3IurZqWAkzEaONVJkp5JHMEFBBW50r+SD68=";
+        hash = "sha256-yEb6GCt29DjZNDsIqDvF/AiCw3QVMxUFKQM22OlMl7Q=";
       };
       "aarch64-linux" = fetchurl {
         url = "https://github.com/PhotonVision/photonvision/releases/download/v${version}/photonvision-v${version}-linuxarm64.jar";
-        hash = "sha256-ninCVxse0x6lBA2NL3kwMeuHAeNzSa9rdP2dnmMNFgc=";
+        hash = "sha256-mNQk8gaTASsmyJUpLLIbG7QRMjbdSN2LMCXx6j3gbCU=";
       };
     }
     .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
 
     install -D $src $out/lib/photonvision.jar
 
-    makeWrapper ${temurin-jre-bin-11}/bin/java $out/bin/photonvision \
+    makeWrapper ${temurin-jre-bin-17}/bin/java $out/bin/photonvision \
       --prefix LD_LIBRARY_PATH : ${
         lib.makeLibraryPath [
           stdenv.cc.cc
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
       } \
       --prefix PATH : ${
         lib.makeBinPath [
-          temurin-jre-bin-11
+          temurin-jre-bin-17
           bash.out
         ]
       } \
