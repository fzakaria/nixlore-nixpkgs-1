From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graphviz: enable tcl support
Date: Wed, 28 Aug 2024 13:32:19 +0000
Message-ID: <337936.patch.8bf07c2bb80e@nixpkgs.nixlore.dev>
In-Reply-To: <337936@nixpkgs.nixlore.dev>
References: <337936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337936/commits/8bf07c2bb80e76675c142c6d06c5f77635a7ce65
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/graphviz/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/graphics/graphviz/default.nix b/pkgs/tools/graphics/graphviz/default.nix
index 9a9bd3a0f2b6..5d70dc876fce 100644
--- a/pkgs/tools/graphics/graphviz/default.nix
+++ b/pkgs/tools/graphics/graphviz/default.nix
@@ -13,6 +13,7 @@
 , libpng
 , libtool
 , pango
+, tcl
 , bash
 , bison
 , xorg
@@ -47,6 +48,7 @@ stdenv.mkDerivation rec {
     python3
     bison
     flex
+    tcl.tclPackageHook
   ];
 
   buildInputs = [
@@ -66,6 +68,7 @@ stdenv.mkDerivation rec {
   configureFlags = [
     "--with-ltdl-lib=${libtool.lib}/lib"
     "--with-ltdl-include=${libtool}/include"
+    "--with-tclsh=${tcl}/bin/tclsh"
   ] ++ optional (xorg == null) "--without-x";
 
   enableParallelBuilding = true;
