From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] gradle: Replace init-deps.gradle with --write-verification-metadata
Date: Tue, 18 Feb 2025 14:17:17 +0000
Message-ID: <383115.patch.d746fb0d33f0@nixpkgs.nixlore.dev>
In-Reply-To: <383115@nixpkgs.nixlore.dev>
References: <383115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383115/commits/d746fb0d33f0f25a5a23ff37174b763df5f64c96
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does effectively the same but is configuration cache and project
isolation compatible.

By default to capture dependencies, the setup-hook runs `gradle help
--write-verification-metadata sha256` which will cause Gradle to
download all dependencies. In case a project has dependency verification
turned on, it runs with the `pgp` flag in addition, so Gradle also downloads
signatures that are required later by the sandboxed build. Since this
results in requests to key servers, mitm-cache is configured to ignore
key server requests.

Fixes #381969
---
 doc/languages-frameworks/gradle.section.md             |  2 +-
 pkgs/applications/office/jabref/default.nix            |  4 ++--
 pkgs/by-name/fa/fastddsgen/package.nix                 |  2 +-
 pkgs/by-name/ke/keyboard-layout-editor/package.nix     |  8 ++++----
 pkgs/by-name/si/signald/package.nix                    |  8 ++++----
 .../tools/build-managers/gradle/init-deps.gradle       |  3 +--
 .../tools/build-managers/gradle/setup-hook.sh          | 10 +++++++++-
 .../tools/build-managers/gradle/update-deps.nix        |  1 +
 8 files changed, 23 insertions(+), 15 deletions(-)

diff --git a/doc/languages-frameworks/gradle.section.md b/doc/languages-frameworks/gradle.section.md
index b2058ef87491..8871be9c8163 100644
--- a/doc/languages-frameworks/gradle.section.md
+++ b/doc/languages-frameworks/gradle.section.md
@@ -163,7 +163,7 @@ The Gradle setup hook accepts the following environment variables:
   the package if `doCheck` is set to `true`. Defaults to `test`.
 - `gradleUpdateTask` - the Gradle task (or tasks) to be used for
   fetching all of the package's dependencies in
-  `mitmCache.updateScript`. Defaults to `nixDownloadDeps`.
+  `mitmCache.updateScript`. Defaults to `help --write-verification-metadata sha256`.
 - `gradleUpdateScript` - the code to run for fetching all of the
   package's dependencies in `mitmCache.updateScript`. Defaults to
   running the `preBuild` and `preGradleUpdate` hooks, running the
diff --git a/pkgs/applications/office/jabref/default.nix b/pkgs/applications/office/jabref/default.nix
index 5b5d63fb5909..9b1fc542d36c 100644
--- a/pkgs/applications/office/jabref/default.nix
+++ b/pkgs/applications/office/jabref/default.nix
@@ -125,8 +125,8 @@ stdenv.mkDerivation rec {
   gradleUpdateScript = ''
     runHook preBuild
 
-    gradle nixDownloadDeps -Dos.arch=amd64
-    gradle nixDownloadDeps -Dos.arch=aarch64
+    gradle --write-verification-metadata sha256 -Dos.arch=amd64
+    gradle --write-verification-metadata sha256 -Dos.arch=aarch64
   '';
 
   meta = with lib; {
diff --git a/pkgs/by-name/fa/fastddsgen/package.nix b/pkgs/by-name/fa/fastddsgen/package.nix
index 8f7e23079ae4..5e97395d9e44 100644
--- a/pkgs/by-name/fa/fastddsgen/package.nix
+++ b/pkgs/by-name/fa/fastddsgen/package.nix
@@ -62,7 +62,7 @@ stdenv.mkDerivation {
     cd thirdparty/idl-parser
     # fix "Task 'submodulesUpdate' not found"
     gradleFlags=
-    gradle nixDownloadDeps
+    gradle --write-verification-metadata sha256
   '';
 
   meta = with lib; {
diff --git a/pkgs/by-name/ke/keyboard-layout-editor/package.nix b/pkgs/by-name/ke/keyboard-layout-editor/package.nix
index babab710e0b6..776b57f84c5e 100644
--- a/pkgs/by-name/ke/keyboard-layout-editor/package.nix
+++ b/pkgs/by-name/ke/keyboard-layout-editor/package.nix
@@ -37,10 +37,10 @@ stdenv.mkDerivation rec {
   gradleUpdateScript = ''
     runHook preBuild
 
-    gradle nixDownloadDeps -Dos.family=linux -Dos.arch=amd64
-    gradle nixDownloadDeps -Dos.family=linux -Dos.arch=aarch64
-    gradle nixDownloadDeps -Dos.name='mac os x' -Dos.arch=amd64
-    gradle nixDownloadDeps -Dos.name='mac os x' -Dos.arch=aarch64
+    gradle --write-verification-metadata sha256 -Dos.family=linux -Dos.arch=amd64
+    gradle --write-verification-metadata sha256 -Dos.family=linux -Dos.arch=aarch64
+    gradle --write-verification-metadata sha256 -Dos.name='mac os x' -Dos.arch=amd64
+    gradle --write-verification-metadata sha256 -Dos.name='mac os x' -Dos.arch=aarch64
   '';
 
   mitmCache = gradle_8.fetchDeps {
diff --git a/pkgs/by-name/si/signald/package.nix b/pkgs/by-name/si/signald/package.nix
index 7b5a2e99025d..df291df5a3fe 100644
--- a/pkgs/by-name/si/signald/package.nix
+++ b/pkgs/by-name/si/signald/package.nix
@@ -89,10 +89,10 @@ stdenv.mkDerivation {
   gradleUpdateScript = ''
     runHook preBuild
 
-    SIGNALD_TARGET=x86_64-unknown-linux-gnu gradle nixDownloadDeps
-    SIGNALD_TARGET=aarch64-unknown-linux-gnu gradle nixDownloadDeps
-    SIGNALD_TARGET=x86_64-apple-darwin gradle nixDownloadDeps
-    SIGNALD_TARGET=aarch64-apple-darwin gradle nixDownloadDeps
+    SIGNALD_TARGET=x86_64-unknown-linux-gnu gradle --write-verification-metadata sha256
+    SIGNALD_TARGET=aarch64-unknown-linux-gnu gradle --write-verification-metadata sha256
+    SIGNALD_TARGET=x86_64-apple-darwin gradle --write-verification-metadata sha256
+    SIGNALD_TARGET=aarch64-apple-darwin gradle --write-verification-metadata sha256
   '';
 
   meta = with lib; {
diff --git a/pkgs/development/tools/build-managers/gradle/init-deps.gradle b/pkgs/development/tools/build-managers/gradle/init-deps.gradle
index 2cb577efaec9..e4d1c98a71a0 100644
--- a/pkgs/development/tools/build-managers/gradle/init-deps.gradle
+++ b/pkgs/development/tools/build-managers/gradle/init-deps.gradle
@@ -2,8 +2,7 @@ gradle.projectsLoaded {
   rootProject.allprojects {
     task nixDownloadDeps {
       doLast {
-        configurations.findAll{it.canBeResolved}.each{it.resolve()}
-        buildscript.configurations.findAll{it.canBeResolved}.each{it.resolve()}
+        throw new RuntimeException("nixDownloadDeps is deprecated. Please use `--write-dependency-metadata sha256` instead, or if the project you're building has dependency verification turned on use `--write-dependency-metadata pgp,sha56`.")
       }
     }
   }
diff --git a/pkgs/development/tools/build-managers/gradle/setup-hook.sh b/pkgs/development/tools/build-managers/gradle/setup-hook.sh
index 6c9c927f0c45..6f490231d267 100644
--- a/pkgs/development/tools/build-managers/gradle/setup-hook.sh
+++ b/pkgs/development/tools/build-managers/gradle/setup-hook.sh
@@ -54,7 +54,15 @@ gradleUpdateScript() {
     runHook preBuild
     runHook preGradleUpdate
 
-    gradle ${enableParallelUpdating:+--parallel} ${gradleUpdateTask:-nixDownloadDeps}
+    # Use Gradle dependency verification feature to force downloading all dependencies.
+    # For projects that have dependency verification turned on run with the `pgp` flag, so that Gradle will
+    # also download asc files for all dependencies. Otherwise signatures would be missing when the project is
+    # build later causing dependency verification to fail.
+    local verificationFlags=sha256
+    if [ -f gradle/verification-metadata.xml ]; then
+        verificationFlags="pgp,sha256"
+    fi
+    gradle ${enableParallelUpdating:+--parallel} ${gradleUpdateTask:-help --write-verification-metadata $verificationFlags}
 
     runHook postGradleUpdate
 }
diff --git a/pkgs/development/tools/build-managers/gradle/update-deps.nix b/pkgs/development/tools/build-managers/gradle/update-deps.nix
index 2e03f70df70c..475553731344 100644
--- a/pkgs/development/tools/build-managers/gradle/update-deps.nix
+++ b/pkgs/development/tools/build-managers/gradle/update-deps.nix
@@ -116,6 +116,7 @@ lib.makeOverridable (
         record \
         --reject '\.(md5|sha(1|256|512:?):?)$' \
         --forget-redirects-from '.*' \
+        --forget '.pks/lookup$' \
         --record-text '/maven-metadata\.xml$' >/dev/null 2>/dev/null &
       MITM_CACHE_PID="$!"
       # wait for mitm-cache to fully start
