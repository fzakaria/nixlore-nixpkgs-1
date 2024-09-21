From: "Mathias Zhang" <me@zzzsy.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libjxl: 0.10.3 -> 0.11.0
Date: Sat, 21 Sep 2024 18:10:31 +0000
Message-ID: <343546.patch.23f433fbf11d@nixpkgs.nixlore.dev>
In-Reply-To: <343546@nixpkgs.nixlore.dev>
References: <343546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343546/commits/23f433fbf11d531eb29ef0544d5e7be10c4c778c
X-GitHub-Login: zzzsyyy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libjxl/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libjxl/default.nix b/pkgs/development/libraries/libjxl/default.nix
index 4ae2657de914..eb9283eb69eb 100644
--- a/pkgs/development/libraries/libjxl/default.nix
+++ b/pkgs/development/libraries/libjxl/default.nix
@@ -27,7 +27,7 @@ in
 
 stdenv.mkDerivation rec {
   pname = "libjxl";
-  version = "0.10.3";
+  version = "0.11.0";
 
   outputs = [ "out" "dev" ];
 
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
     owner = "libjxl";
     repo = "libjxl";
     rev = "v${version}";
-    hash = "sha256-zk/fI1C26K5WC9QBfzS6MqPT9PiR4wmWURjOOIiNsg4=";
+    hash = "sha256-lBc0zP+f44YadwOU9+I+YYWzTrAg7FSfF3IQuh4LjM4=";
     # There are various submodules in `third_party/`.
     fetchSubmodules = true;
   };
@@ -118,9 +118,13 @@ stdenv.mkDerivation rec {
     "-DJPEGXL_FORCE_NEON=ON"
   ];
 
+  # the second substitution fix regex for a2x script
+  # https://github.com/libjxl/libjxl/pull/3842
   postPatch = ''
     substituteInPlace plugins/gdk-pixbuf/jxl.thumbnailer \
       --replace '/usr/bin/gdk-pixbuf-thumbnailer' "$out/libexec/gdk-pixbuf-thumbnailer-jxl"
+    substituteInPlace CMakeLists.txt \
+      --replace 'sh$' 'sh( -e$|$)'
   '';
 
   postInstall = lib.optionalString enablePlugins ''
