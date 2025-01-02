From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] flwrap: fix cross build
Date: Thu, 02 Jan 2025 14:38:30 +0000
Message-ID: <370256.patch.2a6ea1be572c@nixpkgs.nixlore.dev>
In-Reply-To: <370256@nixpkgs.nixlore.dev>
References: <370256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370256/commits/2a6ea1be572cbab04c870d7005c60679d0aabc01
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flwrap/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flwrap/package.nix b/pkgs/by-name/fl/flwrap/package.nix
index e1a4f93a179f..1666191e48a5 100644
--- a/pkgs/by-name/fl/flwrap/package.nix
+++ b/pkgs/by-name/fl/flwrap/package.nix
@@ -16,13 +16,17 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-g1V7bOcgVHpD+Ndn02Nj4I3rGItuQ2qLGlrZZshfGP8=";
   };
 
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
   buildInputs = [
     fltk13
     libjpeg
   ];
 
-  nativeBuildInputs = [
-    pkg-config
+  configureFlags = [
+    "FLTK_CONFIG=${lib.getExe' (lib.getDev fltk13) "fltk-config"}"
   ];
 
   meta = {
