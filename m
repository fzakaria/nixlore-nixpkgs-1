From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] ant.hook: init
Date: Tue, 19 Nov 2024 05:55:27 +0000
Message-ID: <357162.patch.4ffa8854939e@nixpkgs.nixlore.dev>
In-Reply-To: <357162@nixpkgs.nixlore.dev>
References: <357162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357162/commits/4ffa8854939eaa20aeb2da042b1511a2e98aaa1b
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Documentation available in doc/languages-frameworks/ant.section.md,
or in the "Ant" section of the manual once this is merged.
---
 ci/OWNERS                                     |  1 +
 doc/languages-frameworks/ant.section.md       | 51 ++++++++++++++++++
 doc/languages-frameworks/index.md             |  1 +
 doc/redirects.json                            | 24 +++++++++
 pkgs/by-name/an/ant/package.nix               |  2 +
 pkgs/by-name/an/ant/setup-hook/default.nix    |  7 +++
 pkgs/by-name/an/ant/setup-hook/setup-hook.sh  | 52 +++++++++++++++++++
 .../setup-hook/test-findExternalAntTasks.nix  | 31 +++++++++++
 8 files changed, 169 insertions(+)
 create mode 100644 doc/languages-frameworks/ant.section.md
 create mode 100644 pkgs/by-name/an/ant/setup-hook/default.nix
 create mode 100644 pkgs/by-name/an/ant/setup-hook/setup-hook.sh
 create mode 100644 pkgs/by-name/an/ant/setup-hook/test-findExternalAntTasks.nix

diff --git a/ci/OWNERS b/ci/OWNERS
index 51888466bd1a..82f3bc5406eb 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -256,6 +256,7 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 
 # Java
 /doc/languages-frameworks/java.section.md @NixOS/java
+/doc/languages-frameworks/ant.section.md @NixOS/java
 /doc/languages-frameworks/gradle.section.md @NixOS/java
 /doc/languages-frameworks/maven.section.md @NixOS/java
 /nixos/modules/programs/java.nix @NixOS/java
diff --git a/doc/languages-frameworks/ant.section.md b/doc/languages-frameworks/ant.section.md
new file mode 100644
index 000000000000..42b7c018d913
--- /dev/null
+++ b/doc/languages-frameworks/ant.section.md
@@ -0,0 +1,51 @@
+# Ant {#ant}
+
+[Ant](https://ant.apache.org) is a build system.
+It is primarily used to build Java projects.
+
+## `ant.hook` {#ant-hook}
+
+The `ant.hook` setup hook sets `buildPhase` and `checkPhase` by default.
+
+### `ant` thin wrapper {#ant-hook-thin-wrapper}
+
+The `ant` command is thinly wrapped by a Bash function of the same name.
+The function executes `ant` with the contents of the `antFlags` variable
+(and the associated `antFlagsArray`).
+
+This wrapper is always used in place of `ant` inside of the derivation.
+It can be circumvented by calling `command ant`.
+
+### `findExternalAntTasks` {#ant-hook-findExternalAntTasks}
+
+This hook traverses all dependencies of the derivation. If it finds a
+`/share/ant/lib` directory, that directory is appended to `antFlagsArray`
+with the `-lib` argument.
+
+### `buildPhase` {#ant-hook-buildPhase}
+
+The Ant `buildPhase` executes `ant` with no arguments by default.
+
+#### Parameters {#ant-hook-buildPhase-parameters}
+
+`dontUseAntBuild`
+: When set to `true`, disables setting this phase as `buildPhase`.
+`antBuildFlags`
+: Additional flags passed to Ant in this phase.
+`antBuildFlagsArray`
+: Additional flags passed to Ant in this phase, as a Bash array.
+
+### `checkPhase` {#ant-hook-checkPhase}
+
+The Ant `checkPhase` executes `ant check` by default.
+This default can be changed by setting `antCheckFlags` or `antCheckFlagsArray`.
+
+#### Parameters {#ant-hook-checkPhase-parameters}
+
+`dontUseAntCheck`
+: When set to `true`, disables setting this phase as `checkPhase`.
+`antCheckFlags`
+: Additional flags passed to Ant in this phase.
+`antCheckFlagsArray`
+: Additional flags passed to Ant in this phase, as a Bash array.
+
diff --git a/doc/languages-frameworks/index.md b/doc/languages-frameworks/index.md
index 3f4b6c48e764..097548b6e75d 100644
--- a/doc/languages-frameworks/index.md
+++ b/doc/languages-frameworks/index.md
@@ -53,6 +53,7 @@ Each supported language or software ecosystem has its own package set named `<la
 ```{=include=} sections
 agda.section.md
 android.section.md
+ant.section.md
 astal.section.md
 beam.section.md
 chicken.section.md
diff --git a/doc/redirects.json b/doc/redirects.json
index f0e7f455d6a5..cc6c44554d6e 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -2782,6 +2782,30 @@
   "agda-maintaining-packages": [
     "index.html#agda-maintaining-packages"
   ],
+  "ant": [
+    "index.html#ant"
+  ],
+  "ant-hook": [
+    "index.html#ant-hook"
+  ],
+  "ant-hook-findExternalAntTasks": [
+    "index.html#ant-hook-findExternalAntTasks"
+  ],
+  "ant-hook-thin-wrapper": [
+    "index.html#ant-hook-thin-wrapper"
+  ],
+  "ant-hook-buildPhase": [
+    "index.html#ant-hook-buildPhase"
+  ],
+  "ant-hook-buildPhase-parameters": [
+    "index.html#ant-hook-buildPhase-parameters"
+  ],
+  "ant-hook-checkPhase": [
+    "index.html#ant-hook-checkPhase"
+  ],
+  "ant-hook-checkPhase-parameters": [
+    "index.html#ant-hook-checkPhase-parameters"
+  ],
   "android": [
     "index.html#android"
   ],
diff --git a/pkgs/by-name/an/ant/package.nix b/pkgs/by-name/an/ant/package.nix
index d008fc95e832..dea5ae4fc79c 100644
--- a/pkgs/by-name/an/ant/package.nix
+++ b/pkgs/by-name/an/ant/package.nix
@@ -5,6 +5,7 @@
   coreutils,
   makeWrapper,
   gitUpdater,
+  callPackage,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -77,6 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     home = "${finalAttrs.finalPackage}/share/ant";
+    hook = callPackage ./setup-hook { };
     updateScript = gitUpdater {
       rev-prefix = "rel/";
       url = "https://gitbox.apache.org/repos/asf/ant";
diff --git a/pkgs/by-name/an/ant/setup-hook/default.nix b/pkgs/by-name/an/ant/setup-hook/default.nix
new file mode 100644
index 000000000000..420f677c695b
--- /dev/null
+++ b/pkgs/by-name/an/ant/setup-hook/default.nix
@@ -0,0 +1,7 @@
+{ makeSetupHook, callPackage }:
+makeSetupHook {
+  name = "ant-setup-hook";
+  passthru.tests = {
+    findExternalAntTasks = callPackage ./test-findExternalAntTasks.nix { };
+  };
+} ./setup-hook.sh
diff --git a/pkgs/by-name/an/ant/setup-hook/setup-hook.sh b/pkgs/by-name/an/ant/setup-hook/setup-hook.sh
new file mode 100644
index 000000000000..68bc4fea6e3a
--- /dev/null
+++ b/pkgs/by-name/an/ant/setup-hook/setup-hook.sh
@@ -0,0 +1,52 @@
+# shellcheck shell=bash
+# Setup hook for the Ant build system.
+# Full documentation available at /doc/languages-frameworks/ant.section.md
+
+function findExternalAntTasks() {
+  if [ -d "$1/share/ant/lib" ]; then
+    antFlagsArray+=("-lib" "$1/share/ant/lib")
+  fi
+}
+
+addEnvHooks "$targetOffset" findExternalAntTasks
+
+function ant() {
+  local flagsArray=()
+  concatTo flagsArray antFlags antFlagsArray
+  command ant "${flagsArray[@]}" "$@"
+}
+
+function antBuildPhase() {
+  runHook preBuild
+
+  local flagsArray=()
+  concatTo flagsArray antBuildFlags antBuildFlagsArray
+  ant "${flagsArray[@]}"
+
+  runHook postBuild
+}
+
+function antCheckPhase() {
+  runHook preCheck
+
+  local flagsArray=()
+  concatTo flagsArray antCheckFlags antCheckFlagsArray
+
+  # Set a reasonable default
+  if [ ${#flagsArray[@]} -eq 0 ]; then
+    flagsArray=("check")
+  fi
+
+  ant "${flagsArray[@]}"
+
+  runHook postCheck
+}
+
+if [ -z "${dontUseAntBuild-}" ] && [ -z "${buildPhase-}" ]; then
+    buildPhase=antBuildPhase
+fi
+
+if [ -z "${dontUseAntCheck-}" ] && [ -z "${checkPhase-}" ]; then
+    checkPhase=antCheckPhase
+fi
+
diff --git a/pkgs/by-name/an/ant/setup-hook/test-findExternalAntTasks.nix b/pkgs/by-name/an/ant/setup-hook/test-findExternalAntTasks.nix
new file mode 100644
index 000000000000..1976be3de090
--- /dev/null
+++ b/pkgs/by-name/an/ant/setup-hook/test-findExternalAntTasks.nix
@@ -0,0 +1,31 @@
+{
+  stdenvNoCC,
+  writeTextFile,
+  ant,
+}:
+# Check that findExternalAntTasks finds an external Ant task.
+let
+  fake-ant-task = writeTextFile {
+    name = "fake-ant-task";
+    text = ''
+      Hello world! I am a text file with a misleading file extension.
+    '';
+    destination = "/share/ant/lib/fake-ant-task.jar";
+  };
+in
+stdenvNoCC.mkDerivation {
+  name = "ant-test-setup-hook-findExternalAntTasks";
+
+  src = null;
+  dontUnpack = true;
+
+  nativeBuildInputs = [
+    # Ant itself isn't needed for this test; we assume antFlags/antFlagsArray works
+    ant.hook
+    fake-ant-task
+  ];
+
+  buildPhase = ''
+    echo "$antFlags ''${antFlagsArray[@]}" | grep -F -- '-lib ${fake-ant-task}/share/ant/lib' > "$out"
+  '';
+}
