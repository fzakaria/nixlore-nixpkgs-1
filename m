From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fityk: fix cross / strictDeps build
Date: Fri, 03 Jan 2025 14:19:16 +0000
Message-ID: <370617.patch.8c40a322b357@nixpkgs.nixlore.dev>
In-Reply-To: <370617@nixpkgs.nixlore.dev>
References: <370617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370617/commits/8c40a322b357d882e1f98c783d6709f624e968f9
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fityk/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/fityk/package.nix b/pkgs/by-name/fi/fityk/package.nix
index 581b717c0be8..b20eb0ea4a3e 100644
--- a/pkgs/by-name/fi/fityk/package.nix
+++ b/pkgs/by-name/fi/fityk/package.nix
@@ -25,7 +25,11 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-m2RaZMYT6JGwa3sOUVsBIzCdZetTbiygaInQWoJ4m1o=";
   };
 
-  nativeBuildInputs = [ autoreconfHook ];
+  nativeBuildInputs = [
+    autoreconfHook
+    lua
+    swig
+  ];
   buildInputs = [
     wxGTK32
     boost
@@ -35,7 +39,10 @@ stdenv.mkDerivation rec {
     xylib
     readline
     gnuplot
-    swig
+  ];
+
+  configureFlags = [
+    "--with-wx-config=${lib.getExe' (lib.getDev wxGTK32) "wx-config"}"
   ];
 
   env.NIX_CFLAGS_COMPILE = toString [
