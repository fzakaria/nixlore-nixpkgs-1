From: "abalu" <abalu@greenkeypartners.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Add expressive vector engine (eve)
Date: Thu, 01 Aug 2024 16:55:03 +0000
Message-ID: <331556.patch.a9b895da04dd@nixpkgs.nixlore.dev>
In-Reply-To: <331556@nixpkgs.nixlore.dev>
References: <331556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331556/commits/a9b895da04dd8965dca37bd44057a3bc18ceaf8e
X-GitHub-Login: asishbalu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/expressive-vector-engine/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ex/expressive-vector-engine/package.nix b/pkgs/by-name/ex/expressive-vector-engine/package.nix
index 20fef9965f04..8cacb8881c9c 100644
--- a/pkgs/by-name/ex/expressive-vector-engine/package.nix
+++ b/pkgs/by-name/ex/expressive-vector-engine/package.nix
@@ -10,15 +10,17 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "expressive-vector-engine";
-  version = finalAttrs.src.rev;
+  version = "2024-07-23";
 
   src = fetchFromGitHub {
     owner = "jfalcou";
     repo = "eve";
-    rev = "v2023.02.15";
-    hash = "sha256-k7dDtLR9PoJp9SR0z4j6uNwm8JOJQiHXbr09kXtRJ7g=";
+    rev = "df1cac9ccc510ce9841501fbbe6a166a6e7ad5ae";
+    hash = "sha256-prtzUc1hlskQPv7FI5B0PEEVsq3nolYM48DjNO+bwxU=";
   };
 
+  outputs = [ "out" "dev" ];
+
   nativeBuildInputs = [
     cmake
     ninja
@@ -32,6 +34,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  postInstall = ''
+    moveToOutput "lib/*/*.cmake" "$dev"
+  '';
+
   meta = {
     description = ''
       Expressive Vector Engine - SIMD in C++ Goes Brrrr
