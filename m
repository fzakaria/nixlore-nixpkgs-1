From: "Mr-Andersen" <Mr-Andersen+github@cabal.run>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] squirrel-sql: Use jdk17 instead of jre
Date: Fri, 27 Oct 2023 10:13:33 +0000
Message-ID: <263758.patch.9e483b458b22@nixpkgs.nixlore.dev>
In-Reply-To: <263758@nixpkgs.nixlore.dev>
References: <263758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263758/commits/9e483b458b220eb596680d9bcbe875a1df61e0d9
X-GitHub-Login: Mr-Andersen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/database/squirrel-sql/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/database/squirrel-sql/default.nix b/pkgs/development/tools/database/squirrel-sql/default.nix
index 0f866d5e5ae7..0f42e26d3eab 100644
--- a/pkgs/development/tools/database/squirrel-sql/default.nix
+++ b/pkgs/development/tools/database/squirrel-sql/default.nix
@@ -1,7 +1,7 @@
 # To enable specific database drivers, override this derivation and pass the
 # driver packages in the drivers argument (e.g. mysql_jdbc, postgresql_jdbc).
 { lib, stdenv, fetchurl, makeDesktopItem, makeWrapper, unzip
-, jre
+, jdk17
 , drivers ? []
 }:
 stdenv.mkDerivation rec {
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ makeWrapper unzip ];
-  buildInputs = [ jre ];
+  buildInputs = [ jdk17 ];
 
   unpackPhase = ''
     runHook preUnpack
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
     done
     makeWrapper $out/share/squirrel-sql/squirrel-sql.sh $out/bin/squirrel-sql \
       --set CLASSPATH "$cp" \
-      --set JAVA_HOME "${jre}"
+      --set JAVA_HOME "${jdk17}"
     # Make sure above `CLASSPATH` gets picked up
     substituteInPlace $out/share/squirrel-sql/squirrel-sql.sh --replace "-cp \"\$CP\"" "-cp \"\$CLASSPATH:\$CP\""
 
