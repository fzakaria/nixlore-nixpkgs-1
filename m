From: "Carlos Venegas" <carlos@magnitude.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Support OSX ARM64 for Nwjs with editorconfig-checker passed
Date: Sun, 14 Jul 2024 19:32:14 +0000
Message-ID: <327191.patch.c9c4eee10a2a@nixpkgs.nixlore.dev>
In-Reply-To: <327191@nixpkgs.nixlore.dev>
References: <327191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327191/commits/c9c4eee10a2adf30b35eb8de5d0b0ee1ba740ec5
X-GitHub-Login: cavearr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/nwjs/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/nwjs/default.nix b/pkgs/development/tools/nwjs/default.nix
index 78116b30a209..cb06631df899 100644
--- a/pkgs/development/tools/nwjs/default.nix
+++ b/pkgs/development/tools/nwjs/default.nix
@@ -38,9 +38,9 @@
 }:
 
 let
-  bits = if stdenv.hostPlatform.system == "x86_64-linux" then "x64"  else if stdenv.hostPlatform.system == "aarch64-darwin" then "arm64"  else "ia32";
-  os = if stdenv.hostPlatform.system == "aarch64-darwin"  then "osx" else "linux"; 
-  dlextension = if stdenv.hostPlatform.system == "aarch64-darwin"  then "zip" else "tar.gz"; 
+  bits = if stdenv.hostPlatform.system == "x86_64-linux" then "x64" else if stdenv.hostPlatform.system == "aarch64-darwin" then "arm64" else "ia32";
+  os = if stdenv.hostPlatform.system == "aarch64-darwin" then "osx" else "linux";
+  dlextension = if stdenv.hostPlatform.system == "aarch64-darwin" then "zip" else "tar.gz";
   flavor = if sdk then "sdk-" else "";
 
   nwEnvPaths = if os != "osx" then [
@@ -125,7 +125,7 @@ in
       gappsWrapperArgs+=(
           --add-flags "--ozone-platform-hint=auto"
         )
-    else 
+    else
       gappsWrapperArgs+=(
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
     )
