From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sfml: cleanup darwin frameworks
Date: Mon, 13 Jan 2025 15:31:25 +0000
Message-ID: <373487.patch.7f122e1e0762@nixpkgs.nixlore.dev>
In-Reply-To: <373487@nixpkgs.nixlore.dev>
References: <373487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373487/commits/7f122e1e0762985a9d36df9031109576b2114ebe
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/sfml/default.nix | 10 ----------
 pkgs/top-level/all-packages.nix             |  5 ++---
 2 files changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/libraries/sfml/default.nix b/pkgs/development/libraries/sfml/default.nix
index 06a8e8308e4d..21d20d1e46b7 100644
--- a/pkgs/development/libraries/sfml/default.nix
+++ b/pkgs/development/libraries/sfml/default.nix
@@ -17,10 +17,6 @@
   libXrender,
   udev,
   xcbutilimage,
-  IOKit,
-  Foundation,
-  AppKit,
-  OpenAL,
 }:
 
 stdenv.mkDerivation rec {
@@ -54,12 +50,6 @@ stdenv.mkDerivation rec {
       libXrandr
       libXrender
       xcbutilimage
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      IOKit
-      Foundation
-      AppKit
-      OpenAL
     ];
 
   cmakeFlags = [
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eeea7fedfac0..0eb9ab956580 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10577,9 +10577,8 @@ with pkgs;
 
   simpleitk = callPackage ../development/libraries/simpleitk { lua = lua5_4; };
 
-  sfml = callPackage ../development/libraries/sfml {
-    inherit (darwin.apple_sdk.frameworks) IOKit Foundation AppKit OpenAL;
-  };
+  sfml = callPackage ../development/libraries/sfml { };
+
   skawarePackages = recurseIntoAttrs (callPackage ../development/skaware-packages { });
 
   inherit (skawarePackages)
