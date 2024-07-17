From: "Dilip" <igoldlip@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sratoolkit: 2.11.3 -> 3.1.1
Date: Wed, 17 Jul 2024 15:22:36 +0000
Message-ID: <327947.patch.935fa6a1267a@nixpkgs.nixlore.dev>
In-Reply-To: <327947@nixpkgs.nixlore.dev>
References: <327947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327947/commits/935fa6a1267a7287e61d18027adce1da2c705228
X-GitHub-Login: idlip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/biology/sratoolkit/default.nix    | 21 ++++---------------
 1 file changed, 4 insertions(+), 17 deletions(-)

diff --git a/pkgs/applications/science/biology/sratoolkit/default.nix b/pkgs/applications/science/biology/sratoolkit/default.nix
index 62c21a23eb66..8b5e252f2135 100644
--- a/pkgs/applications/science/biology/sratoolkit/default.nix
+++ b/pkgs/applications/science/biology/sratoolkit/default.nix
@@ -2,31 +2,18 @@
 , lib
 , fetchurl
 , autoPatchelfHook
-, libidn
+, libidn2
 , zlib
 , bzip2
 }:
 
-
-let
-  libidn11 = libidn.overrideAttrs (old: {
-    pname = "libidn";
-    version = "1.34";
-    src = fetchurl {
-      url = "mirror://gnu/libidn/libidn-1.34.tar.gz";
-      sha256 = "0g3fzypp0xjcgr90c5cyj57apx1cmy0c6y9lvw2qdcigbyby469p";
-    };
-  });
-
-in
-
 stdenv.mkDerivation rec {
   pname = "sratoolkit";
-  version = "2.11.3";
+  version = "3.1.1";
 
   src = fetchurl {
     url = "https://ftp-trace.ncbi.nlm.nih.gov/sra/sdk/${version}/sratoolkit.${version}-ubuntu64.tar.gz";
-    sha256 = "1590lc4cplxr3lhjqci8fjncy67imn2h14qd2l87chmhjh243qvx";
+    sha256 = "sha256-tmjb+i6TBBdG0cMTaRJyrqS56lKykdevt51G3AU2dog=";
   };
 
   nativeBuildInputs = [
@@ -34,7 +21,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    libidn11
+    libidn2
     zlib
     bzip2
     stdenv.cc.cc.lib
