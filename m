From: "~noodlez1232" <contact@nathanielbarragan.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polyglot: 3.5.1 -> 3.6
Date: Tue, 17 Dec 2024 21:35:48 +0000
Message-ID: <366001.patch.aeb7e0b7a3b4@nixpkgs.nixlore.dev>
In-Reply-To: <366001@nixpkgs.nixlore.dev>
References: <366001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366001/commits/aeb7e0b7a3b4a572d42dd2c695bf1f0341a2261f
X-GitHub-Login: Noodlez1232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm aware of the warnings that occur when starting up from javafx. This
seems to be due to the build creating a fat .jar file as opposed to
splitting javafx into its own separate module and adding that to the
runtime. It's a harmless warning, so I've decided to ignore it.
---
 pkgs/by-name/po/polyglot/package.nix | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/po/polyglot/package.nix b/pkgs/by-name/po/polyglot/package.nix
index a6105e3ac8dc..abf1332faa1c 100644
--- a/pkgs/by-name/po/polyglot/package.nix
+++ b/pkgs/by-name/po/polyglot/package.nix
@@ -6,18 +6,19 @@
   maven,
   libGL,
   xdg-utils,
+  libXxf86vm,
   zip,
   zlib,
 }:
 maven.buildMavenPackage rec {
   pname = "polyglot";
-  version = "3.5.1";
+  version = "3.6";
 
   src = fetchFromGitHub {
     owner = "DraqueT";
     repo = "PolyGlot";
-    rev = version;
-    hash = "sha256-E7wLhohOpWGzXe1zEO9a8aFIVT7/34Wr0dsRzpuf+eY=";
+    rev = "v${version}";
+    hash = "sha256-fAeYrj5x2kGGz+LPnlhR3j+0RSh4akPfN+ZyMMyrndE=";
   };
 
   preBuild = ''
@@ -29,7 +30,7 @@ maven.buildMavenPackage rec {
     cd ../..
   '';
 
-  mvnHash = "sha256-T7es44oNI9EXnpJd/DvYTb4LaJvR3rIdlhD4s/+Bfks=";
+  mvnHash = "sha256-nQScNCkA+eaeL3tcLCec1qIoYO6ct28FLxGp/Cm4nn4=";
   mvnParameters = "-DskipTests";
 
   nativeBuildInputs = [
@@ -49,7 +50,12 @@ maven.buildMavenPackage rec {
     makeWrapper ${jre}/bin/java $out/bin/PolyGlot \
       --add-flags "-Djpackage.app-version=${version}" \
       --add-flags "-jar $out/share/PolyGlotLinA/PolyGlotLinA-${version}-jar-with-dependencies.jar" \
-      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libGL ]}"
+      --prefix LD_LIBRARY_PATH : "${
+        lib.makeLibraryPath [
+          libGL
+          libXxf86vm
+        ]
+      }"
 
     runHook postInstall
   '';
