From: "Thomas Gebert" <thomas@gebert.app>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lightworks: 2023.2 -> 2025.1
Date: Wed, 13 Nov 2024 02:51:19 +0000
Message-ID: <355576.patch.bd0c863eb4c2@nixpkgs.nixlore.dev>
In-Reply-To: <355576@nixpkgs.nixlore.dev>
References: <355576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355576/commits/bd0c863eb4c27b20716022d51dc630f04b7d6384
X-GitHub-Login: Tombert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lightworks/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/lightworks/package.nix b/pkgs/by-name/li/lightworks/package.nix
index 5ecd39de3d93..867819f53272 100644
--- a/pkgs/by-name/li/lightworks/package.nix
+++ b/pkgs/by-name/li/lightworks/package.nix
@@ -25,6 +25,8 @@
   libvdpau,
   twolame,
   gmp,
+  libdrm,
+  libpulseaudio,
 }:
 let
   fullPath = lib.makeLibraryPath [
@@ -49,18 +51,20 @@ let
     libvdpau
     twolame
     gmp
+    libdrm
+    libpulseaudio
   ];
 
   lightworks = stdenv.mkDerivation rec {
-    version = "2023.2";
-    rev = "146752";
+    version = "2025.1";
+    rev = "148287";
     pname = "lightworks";
 
     src =
       if stdenv.hostPlatform.system == "x86_64-linux" then
         fetchurl {
           url = "https://cdn.lwks.com/releases/${version}/lightworks_${version}_r${rev}.deb";
-          sha256 = "sha256-Xjcqdhe85YdPX8AHpKmo/K77AURg0JvtqIvilQOV2ek=";
+          sha256 = "sha256-opYbWzZYim5wqSaxDeGmc10XxFkkE521PDB8OULh7Jc=";
         }
       else
         throw "${pname}-${version} is not supported on ${stdenv.hostPlatform.system}";
