From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maven.buildMavenPackage: support finalAttrs and overrideAttrs
Date: Wed, 27 Nov 2024 13:08:39 +0000
Message-ID: <359573.patch.273061fbc277@nixpkgs.nixlore.dev>
In-Reply-To: <359573@nixpkgs.nixlore.dev>
References: <359573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359573/commits/273061fbc277896997cdb5e3365b4bddf557519a
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maven/build-maven-package.nix | 209 ++++++++++--------
 pkgs/by-name/ma/maven/package.nix             |  30 +--
 2 files changed, 118 insertions(+), 121 deletions(-)

diff --git a/pkgs/by-name/ma/maven/build-maven-package.nix b/pkgs/by-name/ma/maven/build-maven-package.nix
index a84cd64ee43c..b938ee7a25fe 100644
--- a/pkgs/by-name/ma/maven/build-maven-package.nix
+++ b/pkgs/by-name/ma/maven/build-maven-package.nix
@@ -1,105 +1,118 @@
-{ lib
-, stdenv
-, jdk
-, maven
-}:
-
-{ src
-, sourceRoot ? null
-, buildOffline ? false
-, doCheck ? true
-, patches ? [ ]
-, pname
-, version
-, mvnJdk ? jdk
-, mvnHash ? ""
-, mvnFetchExtraArgs ? { }
-, mvnDepsParameters ? ""
-, manualMvnArtifacts ? [ ]
-, manualMvnSources ? [ ]
-, mvnParameters ? ""
-, ...
-} @args:
-
 # originally extracted from dbeaver
 # created to allow using maven packages in the same style as rust
+{
+  lib,
+  stdenv,
+  jdk,
+  maven,
+}:
 
 let
-  mvnSkipTests = lib.optionalString (!doCheck) "-DskipTests";
-  fetchedMavenDeps = stdenv.mkDerivation ({
-    name = "${pname}-${version}-maven-deps";
-    inherit src sourceRoot patches;
-
-    nativeBuildInputs = [
-      maven
-    ] ++ args.nativeBuildInputs or [ ];
-
-    JAVA_HOME = mvnJdk;
-
-    buildPhase = ''
-      runHook preBuild
-    '' + lib.optionalString buildOffline ''
-      mvn de.qaware.maven:go-offline-maven-plugin:1.2.8:resolve-dependencies -Dmaven.repo.local=$out/.m2 ${mvnDepsParameters}
-
-      for artifactId in ${builtins.toString manualMvnArtifacts}
-      do
-        echo "downloading manual $artifactId"
-        mvn dependency:get -Dartifact="$artifactId" -Dmaven.repo.local=$out/.m2
-      done
-
-      for artifactId in ${builtins.toString manualMvnSources}
-      do
-        group=$(echo $artifactId | cut -d':' -f1)
-        artifact=$(echo $artifactId | cut -d':' -f2)
-        echo "downloading manual sources $artifactId"
-        mvn dependency:sources -DincludeGroupIds="$group" -DincludeArtifactIds="$artifact" -Dmaven.repo.local=$out/.m2
-      done
-    '' + lib.optionalString (!buildOffline) ''
-      mvn package -Dmaven.repo.local=$out/.m2 ${mvnSkipTests} ${mvnParameters}
-    '' + ''
-      runHook postBuild
-    '';
-
-    # keep only *.{pom,jar,sha1,nbm} and delete all ephemeral files with lastModified timestamps inside
-    installPhase = ''
-      runHook preInstall
-
-      find $out -type f \( \
-        -name \*.lastUpdated \
-        -o -name resolver-status.properties \
-        -o -name _remote.repositories \) \
-        -delete
-
-      runHook postInstall
-    '';
-
-    # don't do any fixup
-    dontFixup = true;
-    outputHashAlgo = if mvnHash != "" then null else "sha256";
-    outputHashMode = "recursive";
-    outputHash = mvnHash;
-  } // mvnFetchExtraArgs);
+  # almost the some as lib.extends, but it doesn't do `prev //`
+  transforms =
+    transformation: rattrs: # <--- inputs
+    final:
+    transformation final (rattrs final);
 in
-stdenv.mkDerivation (builtins.removeAttrs args [ "mvnFetchExtraArgs" ] // {
-  inherit fetchedMavenDeps;
-
-  nativeBuildInputs = args.nativeBuildInputs or [ ] ++ [
-    maven
-  ];
 
-  JAVA_HOME = mvnJdk;
-
-  buildPhase = ''
-    runHook preBuild
-
-    mvnDeps=$(cp -dpR ${fetchedMavenDeps}/.m2 ./ && chmod +w -R .m2 && pwd)
-    runHook afterDepsSetup
-    mvn package -o -nsu "-Dmaven.repo.local=$mvnDeps/.m2" ${mvnSkipTests} ${mvnParameters}
-
-    runHook postBuild
-  '';
+let
+  transformAttrs =
+    finalAttrs: inputAttrs:
+    let
+      mvnSkipTests = lib.optionalString (!finalAttrs.doCheck) "-DskipTests";
+    in
+    {
+      buildOffline = false;
+      doCheck = true;
+      mvnJdk = jdk;
+      mvnHash = "";
+      mvnParameters = "";
+      mvnDepsParameters = "";
+      manualMvnArtifacts = [ ];
+      manualMvnSources = [ ];
+
+      fetchedMavenDeps = stdenv.mkDerivation (
+        {
+          name = "${finalAttrs.pname}-${finalAttrs.version}-maven-deps";
+          src = finalAttrs.src or null;
+          sourceRoot = finalAttrs.sourceRoot or null;
+          patches = finalAttrs.patches or [ ];
+
+          nativeBuildInputs = [ maven ] ++ inputAttrs.nativeBuildInputs or [ ];
+
+          JAVA_HOME = finalAttrs.mvnJdk;
+
+          buildPhase =
+            ''
+              runHook preBuild
+            ''
+            + lib.optionalString finalAttrs.buildOffline ''
+              mvn de.qaware.maven:go-offline-maven-plugin:1.2.8:resolve-dependencies -Dmaven.repo.local=$out/.m2 ${finalAttrs.mvnDepsParameters}
+
+              for artifactId in ${builtins.toString finalAttrs.manualMvnArtifacts}
+              do
+                echo "downloading manual $artifactId"
+                mvn dependency:get -Dartifact="$artifactId" -Dmaven.repo.local=$out/.m2
+              done
+
+              for artifactId in ${builtins.toString finalAttrs.manualMvnSources}
+              do
+                group=$(echo $artifactId | cut -d':' -f1)
+                artifact=$(echo $artifactId | cut -d':' -f2)
+                echo "downloading manual sources $artifactId"
+                mvn dependency:sources -DincludeGroupIds="$group" -DincludeArtifactIds="$artifact" -Dmaven.repo.local=$out/.m2
+              done
+            ''
+            + lib.optionalString (!finalAttrs.buildOffline) ''
+              mvn package -Dmaven.repo.local=$out/.m2 ${mvnSkipTests} ${finalAttrs.mvnParameters}
+            ''
+            + ''
+              runHook postBuild
+            '';
+
+          # keep only *.{pom,jar,sha1,nbm} and delete all ephemeral files with lastModified timestamps inside
+          installPhase = ''
+            runHook preInstall
+
+            find $out -type f \( \
+              -name \*.lastUpdated \
+              -o -name resolver-status.properties \
+              -o -name _remote.repositories \) \
+              -delete
+
+            runHook postInstall
+          '';
+
+          # don't do any fixup
+          dontFixup = true;
+          outputHashAlgo = if finalAttrs.mvnHash != "" then null else "sha256";
+          outputHashMode = "recursive";
+          outputHash = finalAttrs.mvnHash;
+        }
+        // inputAttrs.mvnFetchExtraArgs or { }
+      );
+
+      JAVA_HOME = finalAttrs.mvnJdk;
+
+      buildPhase = ''
+        runHook preBuild
+
+        mvnDeps=$(cp -dpR ${finalAttrs.fetchedMavenDeps}/.m2 ./ && chmod +w -R .m2 && pwd)
+        runHook afterDepsSetup
+        mvn package -o -nsu "-Dmaven.repo.local=$mvnDeps/.m2" ${mvnSkipTests} ${finalAttrs.mvnParameters}
+
+        runHook postBuild
+      '';
+
+    }
+    // builtins.removeAttrs inputAttrs [ "mvnFetchExtraArgs" ]
+    // {
+      nativeBuildInputs = [ maven ] ++ inputAttrs.nativeBuildInputs or [ ];
+
+      meta = {
+        platforms = maven.meta.platforms;
+      } // inputAttrs.meta or { };
+    };
+in
 
-  meta = args.meta or { } // {
-    platforms = args.meta.platforms or maven.meta.platforms;
-  };
-})
+argsOrFn: stdenv.mkDerivation (transforms transformAttrs (lib.toFunction argsOrFn))
diff --git a/pkgs/by-name/ma/maven/package.nix b/pkgs/by-name/ma/maven/package.nix
index 389c4c0d6284..31078842b6a7 100644
--- a/pkgs/by-name/ma/maven/package.nix
+++ b/pkgs/by-name/ma/maven/package.nix
@@ -33,31 +33,15 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru =
-    let
-      makeOverridableMavenPackage =
-        mavenRecipe: mavenArgs:
-        let
-          drv = mavenRecipe mavenArgs;
-          overrideWith =
-            newArgs: mavenArgs // (if lib.isFunction newArgs then newArgs mavenArgs else newArgs);
-        in
-        drv
-        // {
-          overrideMavenAttrs = newArgs: makeOverridableMavenPackage mavenRecipe (overrideWith newArgs);
-        };
-    in
-    {
-      buildMaven = callPackage ./build-maven.nix {
-        maven = finalAttrs.finalPackage;
-      };
+  passthru = {
+    buildMaven = callPackage ./build-maven.nix {
+      maven = finalAttrs.finalPackage;
+    };
 
-      buildMavenPackage = makeOverridableMavenPackage (
-        callPackage ./build-maven-package.nix {
-          maven = finalAttrs.finalPackage;
-        }
-      );
+    buildMavenPackage = callPackage ./build-maven-package.nix {
+      maven = finalAttrs.finalPackage;
     };
+  };
 
   meta = {
     homepage = "https://maven.apache.org/";
