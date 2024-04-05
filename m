From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] shaka-packager: nixfmt
Date: Fri, 05 Apr 2024 13:51:39 +0000
Message-ID: <301846.patch.ee7a91554333@nixpkgs.nixlore.dev>
In-Reply-To: <301846@nixpkgs.nixlore.dev>
References: <301846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301846/commits/ee7a915543333b493e12500ef04f13e74ef3c8f3
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/shaka-packager/default.nix             | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/video/shaka-packager/default.nix b/pkgs/applications/video/shaka-packager/default.nix
index 039648963f75..c0151ccbba06 100644
--- a/pkgs/applications/video/shaka-packager/default.nix
+++ b/pkgs/applications/video/shaka-packager/default.nix
@@ -1,8 +1,9 @@
-{ lib
-, stdenv
-, fetchurl
-, runCommand
-, shaka-packager
+{
+  lib,
+  stdenv,
+  fetchurl,
+  runCommand,
+  shaka-packager,
 }:
 
 let
@@ -21,8 +22,9 @@ let
     };
   };
 
-  source = sources."${stdenv.hostPlatform.system}"
-    or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+  source =
+    sources."${stdenv.hostPlatform.system}"
+      or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "shaka-packager";
