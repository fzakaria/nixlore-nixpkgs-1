From: "Sam Connelly" <myclevorname@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libticalcs2: 1.1.9 -> 1.1.10
Date: Thu, 02 Jan 2025 23:20:19 +0000
Message-ID: <370419.patch.86885bd51275@nixpkgs.nixlore.dev>
In-Reply-To: <370419@nixpkgs.nixlore.dev>
References: <370419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370419/commits/86885bd51275cff439bcf8d2936c493bbca302da
X-GitHub-Login: myclevorname
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libticalcs2/default.nix          | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/libticalcs2/default.nix b/pkgs/development/libraries/libticalcs2/default.nix
index 0fae58094f4a..c49ec0a43c97 100644
--- a/pkgs/development/libraries/libticalcs2/default.nix
+++ b/pkgs/development/libraries/libticalcs2/default.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   lib,
-  fetchurl,
+  fetchFromGitHub,
   pkg-config,
   autoreconfHook,
   glib,
@@ -14,14 +14,18 @@
   libobjc,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libticalcs2";
-  version = "1.1.9";
-  src = fetchurl {
-    url = "mirror://sourceforge/tilp/${pname}-${version}.tar.bz2";
-    sha256 = "08c9wgrdnyqcs45mx1bjb8riqq81bzfkhgaijxzn96rhpj40fy3n";
+  version = "1.1.10";
+  src = fetchFromGitHub {
+    owner = "debrouxl";
+    repo = "tilibs";
+    rev = "aae5bcf4a6b7c653eaf1d80c752e74eff042b4b5";
+    hash = "sha256-W2SkOsqm3HJ3z6RHua5LQW6Mq1VQHGcouz0Cu/zENJE=";
   };
 
+  sourceRoot = finalAttrs.src.name + "/libticalcs/trunk";
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
@@ -54,4 +58,4 @@ stdenv.mkDerivation rec {
     ];
     platforms = with platforms; linux ++ darwin;
   };
-}
+})
