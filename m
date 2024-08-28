From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] gnulib: 20231109 -> 1.0
Date: Wed, 28 Aug 2024 15:44:45 +0000
Message-ID: <337961.patch.fdfca6bd6cd8@nixpkgs.nixlore.dev>
In-Reply-To: <337961@nixpkgs.nixlore.dev>
References: <337961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337961/commits/fdfca6bd6cd8988274217305ab62b45f2a19ce6e
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/gnulib/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/gnulib/default.nix b/pkgs/development/tools/gnulib/default.nix
index 1a5f173317d1..ed5866f5b2b6 100644
--- a/pkgs/development/tools/gnulib/default.nix
+++ b/pkgs/development/tools/gnulib/default.nix
@@ -1,13 +1,13 @@
-{ lib, stdenv, fetchFromSavannah, python3, perl }:
+{ lib, stdenv, fetchFromSavannah, python3Minimal, perl }:
 
 stdenv.mkDerivation rec {
   pname = "gnulib";
-  version = "20231109";
+  version = "1.0";
 
   src = fetchFromSavannah {
     repo = "gnulib";
-    rev = "2dd1a7984c6b3e6056cef7e3f9933e0039c21634";
-    hash = "sha256-QtWf3mljEnr0TTogkoKN63Y5HTm14A2e/sIXX3xe2SE=";
+    rev = "v${version}";
+    hash = "sha256-8c/qz58w93PU4EiEKRLeSBLQ6eA6o1BdIOtiM9fs5g4=";
   };
 
   postPatch = ''
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
     --replace-fail 'exec perl' 'exec ${lib.getExe perl}'
   '';
 
-  buildInputs = [ python3 ];
+  buildInputs = [ python3Minimal ];
 
   installPhase = ''
     mkdir -p $out/bin
