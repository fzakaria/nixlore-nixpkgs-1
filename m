From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maven.mavenPatchPomHook: init, add to buildMavenPackage
Date: Mon, 11 Nov 2024 07:56:33 +0000
Message-ID: <355153.patch.ba9a0324d2d4@nixpkgs.nixlore.dev>
In-Reply-To: <355153@nixpkgs.nixlore.dev>
References: <355153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355153/commits/ba9a0324d2d4362d86d53a177ac839fd2c4dc401
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maven/build-maven-package.nix |  1 +
 pkgs/by-name/ma/maven/hooks/patch-pom-hook.sh | 24 +++++++++++++++++++
 pkgs/by-name/ma/maven/package.nix             |  9 +++++++
 3 files changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/ma/maven/hooks/patch-pom-hook.sh

diff --git a/pkgs/by-name/ma/maven/build-maven-package.nix b/pkgs/by-name/ma/maven/build-maven-package.nix
index a84cd64ee43c..15dcd2071987 100644
--- a/pkgs/by-name/ma/maven/build-maven-package.nix
+++ b/pkgs/by-name/ma/maven/build-maven-package.nix
@@ -85,6 +85,7 @@ stdenv.mkDerivation (builtins.removeAttrs args [ "mvnFetchExtraArgs" ] // {
 
   nativeBuildInputs = args.nativeBuildInputs or [ ] ++ [
     maven
+    maven.mavenPatchPomHook
   ];
 
   JAVA_HOME = mvnJdk;
diff --git a/pkgs/by-name/ma/maven/hooks/patch-pom-hook.sh b/pkgs/by-name/ma/maven/hooks/patch-pom-hook.sh
new file mode 100644
index 000000000000..c3d185eb8ea5
--- /dev/null
+++ b/pkgs/by-name/ma/maven/hooks/patch-pom-hook.sh
@@ -0,0 +1,24 @@
+# shellcheck shell=bash
+
+# Set project.build.outputTimestamp in pom.xml to the first second of 1980 for reproducibility,
+# assuming that it is not already set.
+function mavenPatchPomPhase() {
+  runHook preMavenPatchPomPhase
+
+  local jarEpoch="1980-01-01T00:01:00Z"
+
+  if @xmlstarlet@ sel -N "ns=http://maven.apache.org/POM/4.0.0" -t -m "/project/properties/project.build.outputTimestamp" -v . -n pom.xml &>/dev/null; then
+    nixWarnLog "${FUNCNAME[0]}: property project.build.outputTimestamp in pom.xml already set, doing nothing"
+  else
+    nixInfoLog "${FUNCNAME[0]}: setting property project.build.outputTimestamp in pom.xml to $jarEpoch"
+    @xmlstarlet@ ed --inplace -N "ns=http://maven.apache.org/POM/4.0.0" \
+      -s "/ns:project/ns:properties" -t elem -n "project.build.outputTimestamp" -v "$jarEpoch" \
+      pom.xml
+  fi
+
+  runHook postMavenPatchPomPhase
+}
+
+if [ -z "${dontPatchMavenPom-}" ]; then
+  appendToVar preConfigurePhases mavenPatchPomPhase
+fi
diff --git a/pkgs/by-name/ma/maven/package.nix b/pkgs/by-name/ma/maven/package.nix
index d48e0448ea12..6cae2bfab2c3 100644
--- a/pkgs/by-name/ma/maven/package.nix
+++ b/pkgs/by-name/ma/maven/package.nix
@@ -5,6 +5,9 @@
   jdk_headless,
   makeWrapper,
   stdenvNoCC,
+  makeSetupHook,
+  substituteAll,
+  xmlstarlet,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -41,6 +44,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     buildMavenPackage = callPackage ./build-maven-package.nix {
       maven = finalAttrs.finalPackage;
     };
+    mavenPatchPomHook = makeSetupHook {
+      name = "maven-patch-pom-hook";
+      substitutions = {
+        xmlstarlet = lib.getExe xmlstarlet;
+      };
+    } ./hooks/patch-pom-hook.sh;
   };
 
   meta = {
