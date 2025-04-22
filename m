From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.dune-release:_2.0.0_=E2=86=92_2.1.0?=
Date: Tue, 22 Apr 2025 06:18:57 +0000
Message-ID: <400746.patch.48b11fbca51e@nixpkgs.nixlore.dev>
In-Reply-To: <400746@nixpkgs.nixlore.dev>
References: <400746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400746/commits/48b11fbca51ef9bb8c7d9380002dfce934f50850
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/ocaml/dune-release/default.nix         | 16 ++--------------
 1 file changed, 2 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/tools/ocaml/dune-release/default.nix b/pkgs/development/tools/ocaml/dune-release/default.nix
index d402387a7778..7fe150f5a1f6 100644
--- a/pkgs/development/tools/ocaml/dune-release/default.nix
+++ b/pkgs/development/tools/ocaml/dune-release/default.nix
@@ -3,7 +3,6 @@
   buildDunePackage,
   fetchurl,
   makeWrapper,
-  fetchpatch,
   curly,
   fmt,
   bos,
@@ -43,24 +42,13 @@ let
 in
 buildDunePackage rec {
   pname = "dune-release";
-  version = "2.0.0";
-  duneVersion = "3";
-
-  minimalOCamlVersion = "4.06";
+  version = "2.1.0";
 
   src = fetchurl {
     url = "https://github.com/ocamllabs/${pname}/releases/download/${version}/${pname}-${version}.tbz";
-    hash = "sha256-u8TgaoeDaDLenu3s1Km/Kh85WHMtvUy7C7Q+OY588Ss=";
+    hash = "sha256-bhDf/zb6mnSB53ibb1yb8Yf1TTmVEu8rb8KUnJieCnY=";
   };
 
-  patches = [
-    # Update tests for dune 3.14 https://github.com/tarides/dune-release/pull/486
-    (fetchpatch {
-      url = "https://github.com/tarides/dune-release/commit/fd0e11cb6d9db2acd772f5cadfb94c72bbcf67a8.patch";
-      hash = "sha256-At24bduds6UwGKGs8cqOn1qaZKElP9TPMSNPimMd1zQ=";
-    })
-  ];
-
   nativeBuildInputs = [ makeWrapper ] ++ runtimeInputs;
   buildInputs = [
     curly
