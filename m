From: "luftmensch-luftmensch" <valentinobocchetti59@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] httpie-desktop: 2025.1.0 -> 2025.2.0
Date: Fri, 14 Mar 2025 18:25:01 +0000
Message-ID: <389888.patch.d3e6e9ee2150@nixpkgs.nixlore.dev>
In-Reply-To: <389888@nixpkgs.nixlore.dev>
References: <389888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389888/commits/d3e6e9ee2150e9c6f75ebcdf78104933fde3145b
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/httpie-desktop/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ht/httpie-desktop/package.nix b/pkgs/by-name/ht/httpie-desktop/package.nix
index 745ada5f71a2..cbc8f16e72bc 100644
--- a/pkgs/by-name/ht/httpie-desktop/package.nix
+++ b/pkgs/by-name/ht/httpie-desktop/package.nix
@@ -4,21 +4,20 @@
   fetchurl,
   stdenv,
 }:
-
 appimageTools.wrapType2 rec {
   pname = "httpie-desktop";
-  version = "2025.1.0";
+  version = "2025.2.0";
 
   src =
     if stdenv.hostPlatform.system == "aarch64-linux" then
       fetchurl {
         url = "https://github.com/httpie/desktop/releases/download/v${version}/HTTPie-${version}-arm64.AppImage";
-        hash = "sha256-YadVCoBNFFco4773COyJOGHtbFKW1zMzi5kazWqIGbY=";
+        hash = "sha256-FBzjlYwgCULgjaJUPALlqqRj7fZMps7hybt5m5EkeAo=";
       }
     else
       fetchurl {
         url = "https://github.com/httpie/desktop/releases/download/v${version}/HTTPie-${version}.AppImage";
-        hash = "sha256-8Ecamw+rmY3iun8ytMsJW3gGHLNcyuZ7VkOiNfiDEyk=";
+        hash = "sha256-qFDiFXQbYAhweQhgYfZW/lUMtmw09tqT9t/GPJRtZU8=";
       };
 
   extraInstallCommands =
@@ -26,12 +25,10 @@ appimageTools.wrapType2 rec {
       contents = appimageTools.extractType2 { inherit pname version src; };
     in
     ''
-      mkdir -p $out/share
-      cp -r ${contents}/usr/share/* $out/share
-      chmod +w $out/share
       install -Dm644 ${contents}/httpie.desktop $out/share/applications/httpie.desktop
       substituteInPlace $out/share/applications/httpie.desktop \
         --replace-fail 'Exec=AppRun' 'Exec=httpie-desktop'
+      cp -r ${contents}/usr/share/* $out/share
     '';
 
   meta = {
