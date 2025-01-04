From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wiiuse: 0.15.5 -> 0.15.6
Date: Sat, 04 Jan 2025 10:46:17 +0000
Message-ID: <370819.patch.1c1b5f8bad4e@nixpkgs.nixlore.dev>
In-Reply-To: <370819@nixpkgs.nixlore.dev>
References: <370819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370819/commits/1c1b5f8bad4ead2f4b1b3ec657c8411c87c103ba
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/wiiuse/wiiuse/releases/tag/0.15.6
---
 pkgs/development/libraries/wiiuse/default.nix | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/wiiuse/default.nix b/pkgs/development/libraries/wiiuse/default.nix
index 2f4222de053e..1c9b78a2b9c7 100644
--- a/pkgs/development/libraries/wiiuse/default.nix
+++ b/pkgs/development/libraries/wiiuse/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   bluez,
   libobjc,
@@ -11,15 +12,25 @@
 stdenv.mkDerivation rec {
 
   pname = "WiiUse";
-  version = "0.15.5";
+  version = "0.15.6";
 
   src = fetchFromGitHub {
     owner = "wiiuse";
     repo = "wiiuse";
     rev = version;
-    sha256 = "05gc3s0wxx7ga4g32yyibyxdh46rm9bbslblrc72ynrjxq98sg13";
+    sha256 = "sha256-l2CS//7rx5J3kI32yTSp0BDtP0T5+riLowtnxnfAotc=";
   };
 
+  patches = [
+    # Fix `.pc` files's double prefixes:
+    #   https://github.com/wiiuse/wiiuse/pull/153
+    (fetchpatch {
+      name = "pc-prefix.patch";
+      url = "https://github.com/wiiuse/wiiuse/commit/9c774ec0b71fa5119eabed823c35e4c745f3277c.patch";
+      hash = "sha256-WEHumCiNzsWfyMl7qu9xrlsNhgNcawdi+EFXf5w8jiE=";
+    })
+  ];
+
   nativeBuildInputs = [ cmake ];
 
   buildInputs =
@@ -32,7 +43,9 @@ stdenv.mkDerivation rec {
 
   propagatedBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ bluez ];
 
-  cmakeFlags = [ "-DBUILD_EXAMPLE_SDL=OFF" ];
+  cmakeFlags = [
+    "-DBUILD_EXAMPLE_SDL=OFF"
+  ] ++ [ (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic)) ];
 
   meta = with lib; {
     description = "Feature complete cross-platform Wii Remote access library";
