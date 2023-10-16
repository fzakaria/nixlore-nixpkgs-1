From: "Skye" <me@skye.vg>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vesktop: fix to work on 23.05
Date: Mon, 16 Oct 2023 11:09:29 +0000
Message-ID: <261384.patch.feef0bad566b@nixpkgs.nixlore.dev>
In-Reply-To: <261384@nixpkgs.nixlore.dev>
References: <261384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261384/commits/feef0bad566bab06c7b6e936266261e22498c525
X-GitHub-Login: vgskye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vesktop/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
index d25167ebe308..16729359f325 100644
--- a/pkgs/by-name/ve/vesktop/package.nix
+++ b/pkgs/by-name/ve/vesktop/package.nix
@@ -13,6 +13,7 @@
 , jq
 , moreutils
 , nodePackages
+, nodejs
 }:
 stdenv.mkDerivation rec {
   pname = "vesktop";
@@ -57,7 +58,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     copyDesktopItems
     nodePackages.pnpm
-    nodePackages.nodejs
+    nodejs
     makeWrapper
   ];
 
@@ -84,7 +85,7 @@ stdenv.mkDerivation rec {
     # using `pnpm exec` here apparently makes it ignore ELECTRON_SKIP_BINARY_DOWNLOAD
     ./node_modules/.bin/electron-builder \
       --dir \
-      -c.electronDist=${electron}/libexec/electron \
+      -c.electronDist=${electron}/lib/electron \
       -c.electronVersion=${electron.version}
   '';
 
