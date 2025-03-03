From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] saxon: use sourceRoot
Date: Mon, 03 Mar 2025 23:00:40 +0000
Message-ID: <386860.patch.4d657c9c560a@nixpkgs.nixlore.dev>
In-Reply-To: <386860@nixpkgs.nixlore.dev>
References: <386860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386860/commits/4d657c9c560a33b93290fce2ac22d36e6c8152b2
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/java/saxon/default.nix          | 25 +++++++++++--------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/libraries/java/saxon/default.nix b/pkgs/development/libraries/java/saxon/default.nix
index d36d0b3cc711..b802b2b09711 100644
--- a/pkgs/development/libraries/java/saxon/default.nix
+++ b/pkgs/development/libraries/java/saxon/default.nix
@@ -41,26 +41,31 @@ let
           unzip
           makeWrapper
         ];
-        dontUnpack = true;
+
+        sourceRoot = ".";
 
         installPhase =
           ''
-            unzip $src -d $out
-            mkdir -p $out/bin $out/share $out/share/java
-            cp -s "$out"/*.jar "$out/share/java/"  # */
-            rm -rf $out/notices
-            mv $out/doc $out/share
+            runHook preInstall
+
+            install -Dm444 -t $out/share/java/ *.jar
+            mv doc $out/share
 
+            mkdir -p $out/bin
             makeWrapper ${lib.getExe jre} $out/bin/${mainProgram} \
-              --add-flags "-jar $out/${jar'}.jar"
+              --add-flags "-jar $out/share/java/${jar'}.jar"
+          ''
+          + lib.optionalString (versionAtLeast finalAttrs.version "11") ''
+            mv lib $out/share/java
           ''
           + lib.optionalString (versionAtLeast finalAttrs.version "8") ''
             makeWrapper ${lib.getExe jre} $out/bin/transform \
-              --add-flags "-cp $out/${jar'}.jar net.sf.saxon.Transform"
+              --add-flags "-cp $out/share/java/${jar'}.jar net.sf.saxon.Transform"
 
             makeWrapper ${lib.getExe jre} $out/bin/query \
-              --add-flags "-cp $out/${jar'}.jar net.sf.saxon.Query"
-          '';
+              --add-flags "-cp $out/share/java/${jar'}.jar net.sf.saxon.Query"
+          ''
+          + "runHook postInstall";
 
         passthru = lib.optionalAttrs (updateScript != null) {
           inherit updateScript;
