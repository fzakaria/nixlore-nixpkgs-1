From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sng: 1.1.0 -> 1.1.1
Date: Fri, 16 Feb 2024 10:07:52 +0000
Message-ID: <289247.patch.ea8dcc8fcfde@nixpkgs.nixlore.dev>
In-Reply-To: <289247@nixpkgs.nixlore.dev>
References: <289247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289247/commits/ea8dcc8fcfde880e42ac00fe4fe5a81f135eac91
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://sourceforge.net/p/sng/code/ci/master/tree/NEWS.adoc
---
 pkgs/tools/graphics/sng/default.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/graphics/sng/default.nix b/pkgs/tools/graphics/sng/default.nix
index a8db32128a5e..5d5bdf549820 100644
--- a/pkgs/tools/graphics/sng/default.nix
+++ b/pkgs/tools/graphics/sng/default.nix
@@ -1,19 +1,27 @@
-{ lib, stdenv, fetchurl, libpng, netpbm }:
+{ lib
+, stdenv
+, fetchurl
+, libpng
+, netpbm
+, asciidoctor
+}:
 
 stdenv.mkDerivation rec {
   pname = "sng";
-  version = "1.1.0";
+  version = "1.1.1";
 
   src = fetchurl {
-    url = "mirror://sourceforge/sng/sng-${version}.tar.gz";
-    sha256 = "06a6ydvx9xb3vxvrzdrg3hq0rjwwj9ibr7fyyxjxq6qx1j3mb70i";
+    url = "mirror://sourceforge/sng/sng-${version}.tar.xz";
+    hash = "sha256-yb37gPWhfbGquTN7rtZKjr6lwN34KRXGiHuM+4fs5h4=";
   };
 
+  nativeBuildInputs = [ asciidoctor ];
   buildInputs = [ libpng ];
 
   configureFlags = [
     "--with-rgbtxt=${netpbm.out}/share/netpbm/misc/rgb.txt"
   ];
+  makeFlags = [ "prefix=${placeholder "out"}" ];
 
   meta = with lib; {
     description = "Minilanguage designed to represent the entire contents of a PNG file in an editable form";
