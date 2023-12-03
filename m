From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] ct: init
Date: Sun, 03 Dec 2023 06:14:03 +0000
Message-ID: <271819.patch.aea28263d435@nixpkgs.nixlore.dev>
In-Reply-To: <271819@nixpkgs.nixlore.dev>
References: <271819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271819/commits/aea28263d435db2fe27cee5fa055196a20132232
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds <nixpkgs/ct>, a single entry point for all
Continuous Testing (CT) runners, whether they are github, gerrit,
ofborg, or something else.

After merging this commit to create <nixpkgs/ct>, we will gradually
migrate the existing CT runners so that they use this interface and
*only* this interface.  This will ensure that all CT actions can be
reproduced locally by individual developers without needing access
to special infrastructure.
---
 .github/CODEOWNERS |  3 ++
 ct/default.nix     | 28 +++++++++++++++++++
 ct/tasks.nix       | 70 ++++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 101 insertions(+)
 create mode 100755 ct/default.nix
 create mode 100644 ct/tasks.nix

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index 78e56796425d..bd427f0eb779 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -18,6 +18,9 @@
 # EditorConfig
 /.editorconfig @Mic92 @zowoq
 
+# single entry point for Continuous Testing (CT) runners (ofborg, github, etc)
+/ct                         @infinisil @amjoseph-nixpkgs
+
 # Libraries
 /lib                        @infinisil
 /lib/systems                @alyssais @ericson2314 @amjoseph-nixpkgs
diff --git a/ct/default.nix b/ct/default.nix
new file mode 100755
index 000000000000..65b37b66ee1a
--- /dev/null
+++ b/ct/default.nix
@@ -0,0 +1,28 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -I nixpkgs=. ./. --pure --run true
+
+#
+# This file is the single entry point for all CT (Continuous
+# Testing) in nixpkgs.  CT is defined to be those checks which
+# should be run upon every set of commits before they are merged.
+#
+# Neither this file nor anything else in the ./ct directory are
+# stable interfaces of nixpkgs.  If you depend on anything other
+# than the exit code returned by `./ct/default.nix` you need to be
+# prepared to respond to and deal with breakage.
+#
+# All CT runners (ofborg, gerrit, github actions, etc, etc) should
+# be configured to invoke this file, which should in turn perform
+# the requested action.  CT actions must be runnable locally,
+# i.e. by an ordinary developer using a nixpkgs checkout.  Please do
+# not write forge-specific/ofborg-specific CT actions.  If you need
+# to pass arguments please use `--arg`; we clear the environment
+# with `--pure`.
+#
+
+{ ...
+}@args:
+
+import ./tasks.nix args
+
+
diff --git a/ct/tasks.nix b/ct/tasks.nix
new file mode 100644
index 000000000000..f35a6b77d1bd
--- /dev/null
+++ b/ct/tasks.nix
@@ -0,0 +1,70 @@
+#
+# This derivation builds a Makefile, which is then passed to gmake
+# in order to perform the necessary CT tasks, with correct
+# dependency ordering and as much parallelism as possible.
+#
+# A Makefile is used solely because we need access to the Nix store
+# (which contains cached artifacts from previous CT runs) in order
+# to get reasonable performance.  Since recursive-nix is neither
+# stable nor ready for use, a Makefile is the simple interim solution.
+#
+# The Makefile contains one big target which runs nix-build on
+# several attributes.  In general you should try to express your CT
+# target by adding additional attributes to this list.  Please add
+# new Makefile targets or shellscript only as a last resort.
+#
+
+{ pkgs-path ? ../.
+, shortRev ? builtins.substring 0 8 (lib.commitIdFromGitRepo ../.git)
+, pkgs ? import pkgs-path {}
+, lib ? pkgs.lib
+}:
+
+let
+
+  # Attrset where the attrname is the target name and the attrvalue
+  # becomes the lines to be used.  No tab characters needed.
+  #
+  # These commands are executed "outside of" nix-build, so they have
+  # access to the shared store which will retain cached artifacts
+  # across CT runs.
+  #
+  targets = {
+    pkgs-test-release =''
+      ${pkgs.nix}/bin/nix-build ./pkgs/test/release
+    '';
+
+    /*
+    libtests = ''
+      ${pkgs.nix}/bin/nix-build ./lib/tests/release.nix
+    '';
+    */
+  };
+
+in
+pkgs.mkShell {
+  pname = "nixpkgs-ct";
+  version = shortRev;
+
+  passAsFile = [ "makefile" ];
+  makefile = ''
+    ${lib.concatStrings
+      (lib.mapAttrsToList
+        (name: val:
+          ''
+          .PHONY: ${name}
+          default: ${name}
+          ${name}:
+          ${lib.concatStringsSep "\n"
+            (map (line: if line=="" then "" else "\t${line}")
+              (lib.splitString "\n" val))}
+          '')
+        targets)}
+  '';
+
+  shellHook = ''
+    unset shellHook
+    set -eu -o pipefail
+    ${pkgs.gnumake}/bin/make -k -j -f $makefilePath default
+  '';
+}
