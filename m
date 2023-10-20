From: "Alex Chen" <alexyfchen@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Patch flutter 3.13.4
Date: Fri, 20 Oct 2023 02:46:19 +0000
Message-ID: <262188.patch.68b79079220d@nixpkgs.nixlore.dev>
In-Reply-To: <262188@nixpkgs.nixlore.dev>
References: <262188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262188/commits/68b79079220d9122d94987b75f7e5cd53e17e776
X-GitHub-Login: Fructokinase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/compilers/flutter/flutter.nix |  5 +++
 .../flutter3/change-flutter-root.patch        | 20 +++++++++
 .../custom-gradle-plugin-build-dir.patch      | 12 +++++
 .../flutter3/set-flutter-gradle-cache.patch   | 45 +++++++++++++++++++
 .../compilers/flutter/sdk-symlink.nix         |  6 +++
 5 files changed, 88 insertions(+)
 create mode 100644 pkgs/development/compilers/flutter/patches/flutter3/change-flutter-root.patch
 create mode 100644 pkgs/development/compilers/flutter/patches/flutter3/custom-gradle-plugin-build-dir.patch
 create mode 100644 pkgs/development/compilers/flutter/patches/flutter3/set-flutter-gradle-cache.patch

diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
index da45fee420d0..6bd317873eea 100644
--- a/pkgs/development/compilers/flutter/flutter.nix
+++ b/pkgs/development/compilers/flutter/flutter.nix
@@ -83,6 +83,11 @@ let
         cp -r . $out
         ln -sf ${dart} $out/bin/cache/dart-sdk
 
+        # Dart VSCode plugin specifically look for the following file in: 
+        # ${dart}/bin/snapshots/analysis_server.dart.snapshot
+        # https://github.com/Dart-Code/Dart-Code/blob/9d852c8a6a2ac1aa99c7b5e8e9b60840329e4f3c/src/extension/sdk/utils.ts#L507
+        ln -sf $out/bin/cache/dart-sdk/bin/snapshots $out/bin/snapshots
+
         runHook postInstall
       '';
 
diff --git a/pkgs/development/compilers/flutter/patches/flutter3/change-flutter-root.patch b/pkgs/development/compilers/flutter/patches/flutter3/change-flutter-root.patch
new file mode 100644
index 000000000000..a61c84558217
--- /dev/null
+++ b/pkgs/development/compilers/flutter/patches/flutter3/change-flutter-root.patch
@@ -0,0 +1,20 @@
+FLUTTER_HOME should the output path of the wrapped and linked flutter in nix store.
+
+diff --git a/bin/internal/shared.sh b/bin/internal/shared.sh
+index 3532c23114..8e3e97172e 100644
+--- a/bin/internal/shared.sh
++++ b/bin/internal/shared.sh
+@@ -182,7 +182,11 @@ function upgrade_flutter () (
+ # and `//bin/dart`). PROG_NAME and BIN_DIR should already be set by those
+ # entrypoints.
+ function shared::execute() {
+-  export FLUTTER_ROOT="$(cd "${BIN_DIR}/.." ; pwd -P)"
++  if [[ -z $FLUTTER_HOME ]]; then
++    export FLUTTER_ROOT="$(cd "${BIN_DIR}/.." ; pwd -P)"
++  else
++    export FLUTTER_ROOT=$FLUTTER_HOME
++  fi
+
+   # If present, run the bootstrap script first
+   BOOTSTRAP_PATH="$FLUTTER_ROOT/bin/internal/bootstrap.sh"
+com
diff --git a/pkgs/development/compilers/flutter/patches/flutter3/custom-gradle-plugin-build-dir.patch b/pkgs/development/compilers/flutter/patches/flutter3/custom-gradle-plugin-build-dir.patch
new file mode 100644
index 000000000000..f1ad98b35c8e
--- /dev/null
+++ b/pkgs/development/compilers/flutter/patches/flutter3/custom-gradle-plugin-build-dir.patch
@@ -0,0 +1,12 @@
+Force gradle to build the plugin in a different directory specified by FLUTTER_GRADLE_PLUGIN_BUILDDIR
+
+diff --git a/packages/flutter_tools/gradle/build.gradle.kts b/packages/flutter_tools/gradle/build.gradle.kts
+index 289693f9a4..f9b9a46de7 100644
+--- a/packages/flutter_tools/gradle/build.gradle.kts
++++ b/packages/flutter_tools/gradle/build.gradle.kts
+@@ -32,3 +32,5 @@ dependencies {
+     //  * AGP version in buildscript block in packages/flutter_tools/gradle/src/main/flutter.groovy
+     compileOnly("com.android.tools.build:gradle:7.3.0")
+ }
++
++buildDir = File(System.getenv("FLUTTER_GRADLE_PLUGIN_BUILDDIR"))
diff --git a/pkgs/development/compilers/flutter/patches/flutter3/set-flutter-gradle-cache.patch b/pkgs/development/compilers/flutter/patches/flutter3/set-flutter-gradle-cache.patch
new file mode 100644
index 000000000000..5cd92bf2a128
--- /dev/null
+++ b/pkgs/development/compilers/flutter/patches/flutter3/set-flutter-gradle-cache.patch
@@ -0,0 +1,45 @@
+Patch the gradle calls within flutter android code to explicitly 
+set --project-cache-dir from FLUTTER_GRADLE_PROJECT_CACHE
+
+otherwise gradle build will attempt to write to the sdk directory.
+
+diff --git a/packages/flutter_tools/lib/src/android/gradle.dart b/packages/flutter_tools/lib/src/android/gradle.dart
+index 6d1e3e7345..8ef5c630c8 100644
+--- a/packages/flutter_tools/lib/src/android/gradle.dart
++++ b/packages/flutter_tools/lib/src/android/gradle.dart
+@@ -181,9 +181,11 @@ class AndroidGradleBuilder implements AndroidBuilder {
+        _usage = usage,
+        _gradleUtils = gradleUtils,
+        _androidStudio = androidStudio,
++       _flutterProjectCacheDir = platform.environment["FLUTTER_GRADLE_PROJECT_CACHE"] ?? "${platform.environment["HOME"]}/.gradle_android_cache",
+        _fileSystemUtils = FileSystemUtils(fileSystem: fileSystem, platform: platform),
+        _processUtils = ProcessUtils(logger: logger, processManager: processManager);
+ 
++  final String _flutterProjectCacheDir;
+   final Java? _java;
+   final Logger _logger;
+   final ProcessUtils _processUtils;
+@@ -283,6 +285,7 @@ class AndroidGradleBuilder implements AndroidBuilder {
+     );
+     final List<String> command = <String>[
+       _gradleUtils.getExecutable(project),
++      '--project-cache-dir=${_flutterProjectCacheDir}',
+       ...options, // suppresses gradle output.
+       taskName,
+     ];
+@@ -358,6 +361,7 @@ class AndroidGradleBuilder implements AndroidBuilder {
+       // This does more than get gradlewrapper. It creates the file, ensures it
+       // exists and verifies the file is executable.
+       _gradleUtils.getExecutable(project),
++      '--project-cache-dir=${_flutterProjectCacheDir}',
+     ];
+ 
+     // All automatically created files should exist.
+@@ -683,6 +687,7 @@ class AndroidGradleBuilder implements AndroidBuilder {
+     );
+     final List<String> command = <String>[
+       _gradleUtils.getExecutable(project),
++      '--project-cache-dir=${_flutterProjectCacheDir}',
+       '-I=$initScript',
+       '-Pflutter-root=$flutterRoot',
+       '-Poutput-dir=${outputDirectory.path}',
diff --git a/pkgs/development/compilers/flutter/sdk-symlink.nix b/pkgs/development/compilers/flutter/sdk-symlink.nix
index 6fb4f5edc0ee..3ad1407c5f64 100644
--- a/pkgs/development/compilers/flutter/sdk-symlink.nix
+++ b/pkgs/development/compilers/flutter/sdk-symlink.nix
@@ -6,6 +6,12 @@ let
       name = "${flutter.name}-sdk-links";
       paths = [ flutter flutter.sdk ];
 
+      # The final flutter binary is required to be a git repo.
+      # https://github.com/flutter/flutter/blob/07042fa27cfb0f536776bc87e1f149c0fa3727fc/bin/internal/shared.sh#L224
+      postBuild = ''
+        ln -s ${flutter.sdk}/.git $out/.git
+      '';
+
       passthru = flutter.passthru // {
         # Update the SDK attribute.
         # This allows any modified SDK files to be included
