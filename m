From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/3]_openbabel:_enable_maestro_and_Schr=C3=B6dinger_file?= =?utf-8?q?_support?=
Date: Fri, 02 Aug 2024 09:41:37 +0000
Message-ID: <331723.patch.352551955867@nixpkgs.nixlore.dev>
In-Reply-To: <331723@nixpkgs.nixlore.dev>
References: <331723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331723/commits/3525519558670643f8d3c90fc71084f52a83f4cf
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openbabel/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/openbabel/default.nix b/pkgs/development/libraries/openbabel/default.nix
index 259fc8ce6903..c08053d6786b 100644
--- a/pkgs/development/libraries/openbabel/default.nix
+++ b/pkgs/development/libraries/openbabel/default.nix
@@ -12,6 +12,9 @@
 , pkg-config
 , swig
 , rapidjson
+, boost
+, maeparser
+, coordgenlibs
 }:
 
 stdenv.mkDerivation rec {
@@ -29,7 +32,7 @@ stdenv.mkDerivation rec {
     sed '1i#include <ctime>' -i include/openbabel/obutil.h # gcc12
   '';
 
-  buildInputs = [ perl zlib libxml2 eigen python cairo pcre swig rapidjson ];
+  buildInputs = [ perl zlib libxml2 eigen python cairo pcre swig rapidjson boost maeparser coordgenlibs ];
 
   nativeBuildInputs = [ cmake pkg-config ];
 
