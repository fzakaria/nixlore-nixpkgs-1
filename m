From: "Alessio Caiazza" <code.git@caiazza.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghostscript: fix dylib loading
Date: Thu, 21 Nov 2024 17:59:41 +0000
Message-ID: <357951.patch.61d35fe1ba6e@nixpkgs.nixlore.dev>
In-Reply-To: <357951@nixpkgs.nixlore.dev>
References: <357951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357951/commits/61d35fe1ba6e440cb10fec0c907507c536f60de0
X-GitHub-Login: nolith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/ghostscript/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/misc/ghostscript/default.nix b/pkgs/misc/ghostscript/default.nix
index 85c814cd9ba2..a5e94f62de5e 100644
--- a/pkgs/misc/ghostscript/default.nix
+++ b/pkgs/misc/ghostscript/default.nix
@@ -140,11 +140,11 @@ stdenv.mkDerivation rec {
     done
   '';
 
-  # dynamic library name only contains maj.min, eg. '9.53'
-  dylib_version = lib.versions.majorMinor version;
+  # dynamic library name only contains major, eg. '10'
+  dylib_version = lib.versions.major version;
   preFixup = lib.optionalString stdenv.isDarwin ''
-    install_name_tool -change libgs.dylib.$dylib_version $out/lib/libgs.dylib.$dylib_version $out/bin/gs
-    install_name_tool -change libgs.dylib.$dylib_version $out/lib/libgs.dylib.$dylib_version $out/bin/gsx
+    install_name_tool -change libgs.$dylib_version.dylib $out/lib/libgs.$dylib_version.dylib $out/bin/gs
+    install_name_tool -change libgs.$dylib_version.dylib $out/lib/libgs.$dylib_version.dylib $out/bin/gsx
   '';
 
   # validate dynamic linkage
