From: "NAHO" <90870942+trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] antora: verify core functionality with a minimal working example
Date: Sun, 04 Aug 2024 22:01:32 +0000
Message-ID: <332341.patch.d5443c91746e@nixpkgs.nixlore.dev>
In-Reply-To: <332341@nixpkgs.nixlore.dev>
References: <332341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332341/commits/d5443c91746ec7b088643129166c7d9e8666ec5d
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Link: https://github.com/NixOS/nixpkgs/pull/332341
---
 pkgs/by-name/an/antora/package.nix            |  6 +-
 pkgs/by-name/an/antora/test/default.nix       | 63 +++++++++++++++++++
 .../test/minimal_working_example/antora.yml   |  7 +++
 .../modules/ROOT/nav.adoc                     |  1 +
 .../modules/ROOT/pages/index.adoc             |  3 +
 5 files changed, 79 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/an/antora/test/default.nix
 create mode 100644 pkgs/by-name/an/antora/test/minimal_working_example/antora.yml
 create mode 100644 pkgs/by-name/an/antora/test/minimal_working_example/modules/ROOT/nav.adoc
 create mode 100644 pkgs/by-name/an/antora/test/minimal_working_example/modules/ROOT/pages/index.adoc

diff --git a/pkgs/by-name/an/antora/package.nix b/pkgs/by-name/an/antora/package.nix
index 23320e04cdd3..74a9ca183be6 100644
--- a/pkgs/by-name/an/antora/package.nix
+++ b/pkgs/by-name/an/antora/package.nix
@@ -1,5 +1,6 @@
 {
   buildNpmPackage,
+  callPackage,
   fetchFromGitLab,
   lib,
   nix-update-script,
@@ -29,7 +30,10 @@ buildNpmPackage rec {
     ln -s $out/lib/node_modules/antora-build/packages/cli/bin/antora $out/bin/antora
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    tests.run = callPackage ./test { };
+    updateScript = nix-update-script { };
+  };
 
   meta = with lib; {
     description = "Modular documentation site generator. Designed for users of Asciidoctor";
diff --git a/pkgs/by-name/an/antora/test/default.nix b/pkgs/by-name/an/antora/test/default.nix
new file mode 100644
index 000000000000..bc55bfc58808
--- /dev/null
+++ b/pkgs/by-name/an/antora/test/default.nix
@@ -0,0 +1,63 @@
+{
+  antora,
+  antora-ui-default,
+  gitMinimal,
+  lib,
+  stdenvNoCC,
+}:
+stdenvNoCC.mkDerivation {
+  name = "${antora.pname}-test";
+  src = ./minimal_working_example;
+
+  postPatch =
+    let
+      date = lib.escapeShellArg "1/1/1970 00:00:00 +0000";
+    in
+    ''
+      # > In order to use a local content repository with Antora, even when using
+      # > the worktree (HEAD), the repository must have at least one commit.
+      # >
+      # > -- https://docs.antora.org/antora/3.1/playbook/content-source-url
+      git init &&
+        GIT_AUTHOR_DATE=${date} \
+        GIT_AUTHOR_EMAIL= \
+        GIT_AUTHOR_NAME=Nixpkgs \
+        GIT_COMMITTER_DATE=${date} \
+        GIT_COMMITTER_EMAIL= \
+        GIT_COMMITTER_NAME=Nixpkgs \
+        git commit --allow-empty --allow-empty-message --message ""
+    '';
+
+  buildPhase =
+    let
+      playbook = builtins.toFile "antora-playbook.json" (
+        builtins.toJSON {
+          content.sources = [ { url = "~+"; } ];
+          runtime.log.failure_level = "warn";
+        }
+      );
+    in
+    ''
+      # The --to-dir and --ui-bundle-url options are not included in the
+      # playbook due to Antora and Nix limitations.
+      antora ${
+        lib.cli.toGNUCommandLineShell { } {
+          cache-dir = "$(mktemp --directory)";
+          to-dir = placeholder "out";
+          ui-bundle-url = "${antora-ui-default}/ui-bundle.zip";
+        }
+      } "${playbook}"
+    '';
+
+  nativeBuildInputs = [
+    antora
+    gitMinimal
+  ];
+
+  meta = {
+    description = "Reproducible Antora test framework";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.naho ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/by-name/an/antora/test/minimal_working_example/antora.yml b/pkgs/by-name/an/antora/test/minimal_working_example/antora.yml
new file mode 100644
index 000000000000..27c21228abaa
--- /dev/null
+++ b/pkgs/by-name/an/antora/test/minimal_working_example/antora.yml
@@ -0,0 +1,7 @@
+---
+name: Antora
+
+nav:
+  - modules/ROOT/nav.adoc
+
+version: ~
diff --git a/pkgs/by-name/an/antora/test/minimal_working_example/modules/ROOT/nav.adoc b/pkgs/by-name/an/antora/test/minimal_working_example/modules/ROOT/nav.adoc
new file mode 100644
index 000000000000..31f850eebfdb
--- /dev/null
+++ b/pkgs/by-name/an/antora/test/minimal_working_example/modules/ROOT/nav.adoc
@@ -0,0 +1 @@
+* xref:index.adoc[]
diff --git a/pkgs/by-name/an/antora/test/minimal_working_example/modules/ROOT/pages/index.adoc b/pkgs/by-name/an/antora/test/minimal_working_example/modules/ROOT/pages/index.adoc
new file mode 100644
index 000000000000..67318787446c
--- /dev/null
+++ b/pkgs/by-name/an/antora/test/minimal_working_example/modules/ROOT/pages/index.adoc
@@ -0,0 +1,3 @@
+= Antora
+
+== Minimal Working Example
