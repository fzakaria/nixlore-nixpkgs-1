From: "Matthieu Coudron" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] jupyter-all: aliased to jupyter.tests
Date: Tue, 02 Jan 2024 17:25:58 +0000
Message-ID: <278315.patch.cece6357b044@nixpkgs.nixlore.dev>
In-Reply-To: <278315@nixpkgs.nixlore.dev>
References: <278315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278315/commits/cece6357b04448b63720ae12d540813c157aef29
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jupyter-all is not really something usable out of the box, mostly
something used as a test. This PR moves it to jupyter.tests to reflect
that.
---
 pkgs/applications/editors/jupyter/default.nix       |  3 +++
 pkgs/applications/editors/jupyter/tests/default.nix | 11 +++++++++++
 pkgs/top-level/aliases.nix                          |  1 +
 pkgs/top-level/all-packages.nix                     |  8 --------
 4 files changed, 15 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/applications/editors/jupyter/tests/default.nix

diff --git a/pkgs/applications/editors/jupyter/default.nix b/pkgs/applications/editors/jupyter/default.nix
index 57122d173a44..2cd17b712b12 100644
--- a/pkgs/applications/editors/jupyter/default.nix
+++ b/pkgs/applications/editors/jupyter/default.nix
@@ -3,6 +3,7 @@
 { python3
 , jupyter-kernel
 , definitions ? jupyter-kernel.default
+, callPackage
 }:
 
 let
@@ -12,6 +13,8 @@ let
     makeWrapperArgs = ["--set JUPYTER_PATH ${jupyterPath}"];
   }).overrideAttrs(oldAttrs: {
     meta = oldAttrs.meta // { mainProgram = "jupyter-notebook"; };
+
+    passthru.tests = callPackage ./tests {};
   });
 in
 
diff --git a/pkgs/applications/editors/jupyter/tests/default.nix b/pkgs/applications/editors/jupyter/tests/default.nix
new file mode 100644
index 000000000000..9d5bdd80aa07
--- /dev/null
+++ b/pkgs/applications/editors/jupyter/tests/default.nix
@@ -0,0 +1,11 @@
+{ pkgs }:
+{
+  jupyter-all = pkgs.jupyter.override {
+    definitions = {
+      clojure = pkgs.clojupyter.definition;
+      octave = pkgs.octave-kernel.definition;
+      # wolfram = wolfram-for-jupyter-kernel.definition; # unfree
+    };
+  };
+
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 79c739e47f89..6b65b3d3f2f4 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -435,6 +435,7 @@ mapAliases ({
   jfbview = throw "'jfbview' has been removed, because it depends on an outdated and insecure version of mupdf"; # Added 2023-06-27
   jira-cli = throw "jira-cli was removed because it is no longer maintained"; # Added 2023-02-28
   join-desktop = throw "'join-desktop' has been removed because it is unmaintained upstream"; # Added 2023-10-04
+  jupyter-all = jupyter.tests;
 
   # Julia
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 06c0f51944ac..5160f14623be 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9723,14 +9723,6 @@ with pkgs;
   jupyter = callPackage ../applications/editors/jupyter { };
   jupyterLib = callPackage ../applications/editors/jupyter/lib.nix { };
 
-  jupyter-all = jupyter.override {
-    definitions = {
-      clojure = clojupyter.definition;
-      octave = octave-kernel.definition;
-      # wolfram = wolfram-for-jupyter-kernel.definition; # unfree
-    };
-  };
-
   jupyter-console = callPackage ../applications/editors/jupyter/console.nix { };
 
   jupyter-kernel = callPackage ../applications/editors/jupyter/kernel.nix { };
