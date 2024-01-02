From: "Guillaume Maudoux" <guillaume.maudoux@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/40] bazel_7: split tests for clarity
Date: Tue, 02 Jan 2024 08:19:56 +0000
Message-ID: <278226.patch.a16b8d45377d@nixpkgs.nixlore.dev>
In-Reply-To: <278226@nixpkgs.nixlore.dev>
References: <278226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278226/commits/a16b8d45377d8a8199c8517db0808a7077bb913f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d1f60e013bc9af231f66a013c2a467ffc9b3c123)
---
 .../build-managers/bazel/bazel_7/default.nix  | 159 ++----------------
 .../build-managers/bazel/bazel_7/tests.nix    | 148 ++++++++++++++++
 2 files changed, 160 insertions(+), 147 deletions(-)
 create mode 100644 pkgs/development/tools/build-managers/bazel/bazel_7/tests.nix

diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
index 06f70bea5d39..08f42d1fa7e2 100644
--- a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
@@ -1,17 +1,22 @@
 { stdenv
+  # nix tooling and utilities
 , callPackage
 , lib
 , fetchurl
 , fetchpatch
 , fetchFromGitHub
-, installShellFiles
 , runCommand
 , runCommandCC
 , makeWrapper
 , recurseIntoAttrs
 , newScope
+, writeTextFile
+, autoPatchelfHook
+, substituteAll
   # this package (through the fixpoint glass)
 , bazel_self
+  # native build inputs
+, runtimeShell
 , lr
 , xe
 , zip
@@ -28,12 +33,15 @@
 , findutils
 , diffutils
 , gnupatch
+, file
+, installShellFiles
   # updater
 , python3
 , writeScript
   # Apple dependencies
 , cctools
 , libcxx
+, sigtool
 , CoreFoundation
 , CoreServices
 , Foundation
@@ -41,24 +49,11 @@
   # Allow to independently override the jdks used to build and run respectively
 , buildJdk
 , runJdk
-, runtimeShell
   # Downstream packages for tests
 , bazel-watcher
   # Always assume all markers valid (this is needed because we remove markers; they are non-deterministic).
   # Also, don't clean up environment variables (so that NIX_ environment variables are passed to compilers).
 , enableNixHacks ? false
-, gcc-unwrapped
-, autoPatchelfHook
-, file
-, substituteAll
-, writeTextFile
-, writeText
-, darwin
-, jdk11_headless
-, jdk17_headless
-, openjdk8
-, ripgrep
-, sigtool
 }:
 
 let
@@ -259,139 +254,9 @@ stdenv.mkDerivation rec {
   #     nix-build . -A bazel_7.tests
   #
   # in the nixpkgs checkout root to exercise them locally.
-  passthru.tests =
-    let
-      runLocal = name: attrs: script:
-        let
-          attrs' = removeAttrs attrs [ "buildInputs" ];
-          buildInputs = attrs.buildInputs or [ ];
-        in
-        runCommandCC name
-          ({
-            inherit buildInputs;
-            preferLocalBuild = true;
-            meta.platforms = platforms;
-          } // attrs')
-          script;
-
-      # bazel wants to extract itself into $install_dir/install every time it runs,
-      # so let’s do that only once.
-      extracted = bazelPkg:
-        let
-          install_dir =
-            # `install_base` field printed by `bazel info`, minus the hash.
-            # yes, this path is kinda magic. Sorry.
-            "$HOME/.cache/bazel/_bazel_nixbld";
-        in
-        runLocal "bazel-extracted-homedir" { passthru.install_dir = install_dir; } ''
-          export HOME=$(mktemp -d)
-          touch WORKSPACE # yeah, everything sucks
-          install_base="$(${bazelPkg}/bin/bazel info install_base)"
-          # assert it’s actually below install_dir
-          [[ "$install_base" =~ ${install_dir} ]] \
-            || (echo "oh no! $install_base but we are \
-          trying to copy ${install_dir} to $out instead!"; exit 1)
-          cp -R ${install_dir} $out
-        '';
-
-      bazelTest = { name, bazelScript, workspaceDir, bazelPkg, buildInputs ? [ ] }:
-        let
-          be = extracted bazelPkg;
-        in
-        runLocal name
-          {
-            inherit buildInputs;
-            # Necessary for the tests to pass on Darwin with sandbox enabled.
-            __darwinAllowLocalNetworking = true;
-          }
-          ''
-            # Bazel needs a real home for self-extraction and internal cache
-            export HOME=$(mktemp -d)
-
-            ${# Concurrent bazel invocations have the same workspace path.
-              # On darwin, for some reason, it means they access and corrupt the same execroot.
-              # Having a different workspace path ensures we use different execroots.
-              # A different user seems to be enough for a different bazel cache root.
-              lib.optionalString isDarwin ''
-                export USER=$(basename $HOME)
-                # cd $(mktemp --tmpdir=. -d)
-              ''
-            }
-            ${# Speed-up tests by caching bazel extraction.
-              # Except on Darwin, because nobody knows how Darwin works.
-              lib.optionalString (!isDarwin) ''
-                mkdir -p ${be.install_dir}
-                cp -R ${be}/install ${be.install_dir}
-
-                # https://stackoverflow.com/questions/47775668/bazel-how-to-skip-corrupt-installation-on-centos6
-                # Bazel checks whether the mtime of the install dir files
-                # is >9 years in the future, otherwise it extracts itself again.
-                # see PosixFileMTime::IsUntampered in src/main/cpp/util
-                # What the hell bazel.
-                ${lr}/bin/lr -0 -U ${be.install_dir} | ${xe}/bin/xe -N0 -0 touch --date="9 years 6 months" {}
-              ''
-            }
-            ${# Note https://github.com/bazelbuild/bazel/issues/5763#issuecomment-456374609
-              # about why to create a subdir for the workspace.
-              '' cp -r ${workspaceDir} wd && chmod u+w wd && cd wd ''
-            }
-            ${# run the actual test snippet
-              bazelScript
-            }
-            ${# Try to keep darwin clean of our garbage
-              lib.optionalString isDarwin ''
-                rm -rf $HOME || true
-              ''
-            }
-
-            touch $out
-          '';
-
-      bazel-examples = fetchFromGitHub {
-        owner = "bazelbuild";
-        repo = "examples";
-        rev = "93564e1f1e7a3c39d6a94acee12b8d7b74de3491";
-        hash = "sha256-DaPKp7Sn5uvfZRjdDx6grot3g3B7trqCyL0TRIdwg98=";
-      };
-
-      callBazelTest = newScope {
-        inherit runLocal bazelTest bazel-examples distDir;
-        inherit Foundation;
-        extraBazelArgs = ''
-          --repository_cache=${repoCache} \
-          --repo_env=JAVA_HOME=${runJdk}${if isDarwin then "/zulu-17.jdk/Contents/Home" else "/lib/openjdk"} \
-        '';
-        bazel = bazel_self;
-      };
-
-      bazelWithNixHacks = bazel_self.override { enableNixHacks = true; };
-
-    in
-    (lib.optionalAttrs (!stdenv.hostPlatform.isDarwin) {
-      # `extracted` doesn’t work on darwin
-      shebang = callBazelTest ../shebang-test.nix { inherit extracted; };
-    }) // {
-      bashTools = callBazelTest ../bash-tools-test.nix { };
-      cpp = callBazelTest ../cpp-test.nix { };
-      java = callBazelTest ../java-test.nix { };
-      # TODO: protobuf tests just fail for now.
-      #protobuf = callBazelTest ../protobuf-test.nix { };
-      pythonBinPath = callBazelTest ../python-bin-path-test.nix { };
-
-      bashToolsWithNixHacks = callBazelTest ../bash-tools-test.nix { bazel = bazelWithNixHacks; };
-
-      cppWithNixHacks = callBazelTest ../cpp-test.nix { bazel = bazelWithNixHacks; };
-      javaWithNixHacks = callBazelTest ../java-test.nix { bazel = bazelWithNixHacks; };
-      #protobufWithNixHacks = callBazelTest ../protobuf-test.nix { bazel = bazelWithNixHacks; };
-      pythonBinPathWithNixHacks = callBazelTest ../python-bin-path-test.nix { bazel = bazelWithNixHacks; };
-
-      # downstream packages using buildBazelPackage
-      # fixed-output hashes of the fetch phase need to be spot-checked manually
-      # TODO
-      #downstream = recurseIntoAttrs ({
-      #  inherit bazel-watcher;
-      #});
-    };
+  passthru.tests = callPackage ./tests.nix {
+    inherit Foundation bazel_self distDir repoCache runJdk;
+  };
 
   src_for_updater = stdenv.mkDerivation rec {
     name = "updater-sources";
diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/tests.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/tests.nix
new file mode 100644
index 000000000000..af5eed6b1531
--- /dev/null
+++ b/pkgs/development/tools/build-managers/bazel/bazel_7/tests.nix
@@ -0,0 +1,148 @@
+{ lib
+  # tooling
+, fetchFromGitHub
+, newScope
+, runCommandCC
+, stdenv
+  # inputs
+, Foundation
+, bazel_self
+, distDir
+, lr
+, repoCache
+, runJdk
+, xe
+}:
+let
+  inherit (stdenv.hostPlatform) isDarwin;
+
+  runLocal = name: attrs: script:
+    let
+      attrs' = removeAttrs attrs [ "buildInputs" ];
+      buildInputs = attrs.buildInputs or [ ];
+    in
+    runCommandCC name
+      ({
+        inherit buildInputs;
+        preferLocalBuild = true;
+        meta.platforms = bazel_self.meta.platforms;
+      } // attrs')
+      script;
+
+  # bazel wants to extract itself into $install_dir/install every time it runs,
+  # so let’s do that only once.
+  extracted = bazelPkg:
+    let
+      install_dir =
+        # `install_base` field printed by `bazel info`, minus the hash.
+        # yes, this path is kinda magic. Sorry.
+        "$HOME/.cache/bazel/_bazel_nixbld";
+    in
+    runLocal "bazel-extracted-homedir" { passthru.install_dir = install_dir; } ''
+      export HOME=$(mktemp -d)
+      touch WORKSPACE # yeah, everything sucks
+      install_base="$(${bazelPkg}/bin/bazel info install_base)"
+      # assert it’s actually below install_dir
+      [[ "$install_base" =~ ${install_dir} ]] \
+        || (echo "oh no! $install_base but we are \
+      trying to copy ${install_dir} to $out instead!"; exit 1)
+      cp -R ${install_dir} $out
+    '';
+
+  bazelTest = { name, bazelScript, workspaceDir, bazelPkg, buildInputs ? [ ] }:
+    runLocal name
+      {
+        inherit buildInputs;
+        # Necessary for the tests to pass on Darwin with sandbox enabled.
+        __darwinAllowLocalNetworking = true;
+      }
+      ''
+        # Bazel needs a real home for self-extraction and internal cache
+        export HOME=$(mktemp -d)
+
+        ${# Concurrent bazel invocations have the same workspace path.
+          # On darwin, for some reason, it means they access and corrupt the same execroot.
+          # Having a different workspace path ensures we use different execroots.
+          # A different user seems to be enough for a different bazel cache root.
+          lib.optionalString isDarwin ''
+            export USER=$(basename $HOME)
+            # cd $(mktemp --tmpdir=. -d)
+          ''
+        }
+        ${# Speed-up tests by caching bazel extraction.
+          # Except on Darwin, because nobody knows how Darwin works.
+          let bazelExtracted = extracted bazelPkg;
+          in lib.optionalString (!isDarwin) ''
+            mkdir -p ${bazelExtracted.install_dir}
+            cp -R ${bazelExtracted}/install ${bazelExtracted.install_dir}
+
+            # https://stackoverflow.com/questions/47775668/bazel-how-to-skip-corrupt-installation-on-centos6
+            # Bazel checks whether the mtime of the install dir files
+            # is >9 years in the future, otherwise it extracts itself again.
+            # see PosixFileMTime::IsUntampered in src/main/cpp/util
+            # What the hell bazel.
+            ${lr}/bin/lr -0 -U ${bazelExtracted.install_dir} | ${xe}/bin/xe -N0 -0 touch --date="9 years 6 months" {}
+          ''
+        }
+        ${# Note https://github.com/bazelbuild/bazel/issues/5763#issuecomment-456374609
+          # about why to create a subdir for the workspace.
+          '' cp -r ${workspaceDir} wd && chmod u+w wd && cd wd ''
+        }
+        ${# run the actual test snippet
+          bazelScript
+        }
+        ${# Try to keep darwin clean of our garbage
+          lib.optionalString isDarwin ''
+            rm -rf $HOME || true
+          ''
+        }
+
+        touch $out
+      '';
+
+  bazel-examples = fetchFromGitHub {
+    owner = "bazelbuild";
+    repo = "examples";
+    rev = "93564e1f1e7a3c39d6a94acee12b8d7b74de3491";
+    hash = "sha256-DaPKp7Sn5uvfZRjdDx6grot3g3B7trqCyL0TRIdwg98=";
+  };
+
+  callBazelTest = newScope {
+    inherit runLocal bazelTest bazel-examples distDir;
+    inherit Foundation;
+    extraBazelArgs = ''
+      --repository_cache=${repoCache} \
+      --repo_env=JAVA_HOME=${runJdk}${if isDarwin then "/zulu-17.jdk/Contents/Home" else "/lib/openjdk"} \
+    '';
+    bazel = bazel_self;
+  };
+
+  bazelWithNixHacks = bazel_self.override { enableNixHacks = true; };
+
+in
+(lib.optionalAttrs (!stdenv.hostPlatform.isDarwin) {
+  # `extracted` doesn’t work on darwin
+  shebang = callBazelTest ../shebang-test.nix { inherit extracted; };
+}) // {
+  bashTools = callBazelTest ../bash-tools-test.nix { };
+  cpp = callBazelTest ../cpp-test.nix { };
+  java = callBazelTest ../java-test.nix { };
+  # TODO: protobuf tests just fail for now.
+  #protobuf = callBazelTest ../protobuf-test.nix { };
+  pythonBinPath = callBazelTest ../python-bin-path-test.nix { };
+
+  bashToolsWithNixHacks = callBazelTest ../bash-tools-test.nix { bazel = bazelWithNixHacks; };
+
+  cppWithNixHacks = callBazelTest ../cpp-test.nix { bazel = bazelWithNixHacks; };
+  javaWithNixHacks = callBazelTest ../java-test.nix { bazel = bazelWithNixHacks; };
+  #protobufWithNixHacks = callBazelTest ../protobuf-test.nix { bazel = bazelWithNixHacks; };
+  pythonBinPathWithNixHacks = callBazelTest ../python-bin-path-test.nix { bazel = bazelWithNixHacks; };
+
+  # downstream packages using buildBazelPackage
+  # fixed-output hashes of the fetch phase need to be spot-checked manually
+  # TODO
+  #downstream = recurseIntoAttrs ({
+  #  inherit bazel-watcher;
+  #});
+}
+
