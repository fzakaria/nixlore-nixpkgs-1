From: "Katalin Rebhan" <me@dblsaiko.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] releaseTools: remove mvnBuild
Date: Tue, 08 Jul 2025 01:26:27 +0000
Message-ID: <423355.patch.254a09d4be48@nixpkgs.nixlore.dev>
In-Reply-To: <423355@nixpkgs.nixlore.dev>
References: <423355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423355/commits/254a09d4be48b0f6e02bb91b1b6e6971a66727ed
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Undocumented, unmaintained and unused.
---
 doc/release-notes/rl-2511.section.md       |   2 +-
 pkgs/build-support/release/default.nix     |  10 +-
 pkgs/build-support/release/maven-build.nix | 106 ---------------------
 3 files changed, 2 insertions(+), 116 deletions(-)
 delete mode 100644 pkgs/build-support/release/maven-build.nix

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index 56f918212773..9b278d0a3ffc 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -166,7 +166,7 @@
 
 - `deabbeef` no longer support `gtk2`.
 
-- `debBuild` and `rpmBuild` in `releaseTools` have been removed.
+- `debBuild`, `rpmBuild` and `mvnBuild` in `releaseTools` have been removed.
 
 - `tooling-language-server` has been renamed to `deputy` (both the package and binary), following the rename of the upstream project.
 
diff --git a/pkgs/build-support/release/default.nix b/pkgs/build-support/release/default.nix
index 78f1b811b366..50b85fc50c2c 100644
--- a/pkgs/build-support/release/default.nix
+++ b/pkgs/build-support/release/default.nix
@@ -22,6 +22,7 @@ in
 
 rec {
   debBuild = throw "removed (8 Jul 2025)";
+  mvnBuild = throw "removed (8 Jul 2025)";
   rpmBuild = throw "removed (8 Jul 2025)";
 
   sourceTarball =
@@ -50,15 +51,6 @@ rec {
       // args
     );
 
-  mvnBuild =
-    args:
-    import ./maven-build.nix (
-      {
-        inherit lib stdenv;
-      }
-      // args
-    );
-
   nixBuild =
     args:
     import ./nix-build.nix (
diff --git a/pkgs/build-support/release/maven-build.nix b/pkgs/build-support/release/maven-build.nix
deleted file mode 100644
index 7ac95a5e73de..000000000000
--- a/pkgs/build-support/release/maven-build.nix
+++ /dev/null
@@ -1,106 +0,0 @@
-{
-  stdenv,
-  lib,
-  name,
-  src,
-  doTest ? true,
-  doTestCompile ? true,
-  doJavadoc ? false,
-  doCheckstyle ? false,
-  doRelease ? false,
-  includeTestClasses ? true,
-  extraMvnFlags ? "",
-  ...
-}@args:
-
-let
-  mvnFlags = lib.escapeShellArgs [
-    "-Dmaven.repo.local=$M2_REPO"
-    (lib.optionalString (!doTest) "-Dmaven.test.skip.exec=true")
-    "${extraMvnFlags}"
-  ];
-in
-
-stdenv.mkDerivation (
-  {
-    inherit name src;
-    phases = "setupPhase unpackPhase patchPhase mvnCompile ${lib.optionalString doTestCompile "mvnTestCompile mvnTestJar"} ${lib.optionalString doTest "mvnTest"} ${lib.optionalString doJavadoc "mvnJavadoc"} ${lib.optionalString doCheckstyle "mvnCheckstyle"} mvnJar mvnAssembly mvnRelease finalPhase";
-
-    setupPhase = ''
-      runHook preSetupPhase
-
-      mkdir -p $out/nix-support
-      export LANG="en_US.UTF-8"
-      export LOCALE_ARCHIVE=$glibcLocales/lib/locale/locale-archive
-      export M2_REPO=$TMPDIR/repository
-
-      runHook postSetupPhase
-    '';
-
-    mvnCompile = ''
-      mvn compile ${mvnFlags}
-    '';
-
-    mvnTestCompile = ''
-      mvn test-compile ${mvnFlags}
-    '';
-
-    mvnTestJar = ''
-      mvn jar:test-jar ${mvnFlags}
-    '';
-
-    mvnTest = ''
-      mvn test ${mvnFlags}
-
-      if [ -d target/site/cobertura ] ; then
-        echo "report coverage $out/site/cobertura" >> $out/nix-support/hydra-build-products
-      fi
-
-      if [ -d target/surefire-reports ] ; then
-        mvn surefire-report:report-only
-        echo "report coverage $out/site/surefire-report.html" >> $out/nix-support/hydra-build-products
-      fi
-    '';
-
-    mvnJavadoc = ''
-      mvn javadoc:javadoc ${mvnFlags}
-      echo "report javadoc $out/site/apidocs" >> $out/nix-support/hydra-build-products
-    '';
-
-    mvnCheckstyle = ''
-      mvn checkstyle:checkstyle ${mvnFlags}
-      echo "report checkstyle $out/site/checkstyle.html" >> $out/nix-support/hydra-build-products
-    '';
-
-    mvnJar = ''
-      mvn jar:jar ${mvnFlags}
-    '';
-
-    mvnAssembly = ''
-      mvn assembly:assembly -Dmaven.test.skip=true ${mvnFlags}
-    '';
-
-    mvnRelease = ''
-      mkdir -p $out/release
-
-      zip=$(ls target/*.zip| head -1)
-      releaseName=$(basename $zip .zip)
-      releaseName="$releaseName-r${toString src.rev or "0"}"
-      cp $zip $out/release/$releaseName.zip
-
-      echo "$releaseName" > $out/nix-support/hydra-release-name
-
-      ${lib.optionalString doRelease ''
-        echo "file zip $out/release/$releaseName.zip" >> $out/nix-support/hydra-build-products
-      ''}
-    '';
-
-    finalPhase = ''
-      if [ -d target/site ] ; then
-        cp -R target/site $out/
-        echo "report site $out/site" >> $out/nix-support/hydra-build-products
-      fi
-    '';
-  }
-  // args
-)
