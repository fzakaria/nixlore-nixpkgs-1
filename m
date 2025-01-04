From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/40] python312Packages.pypass: replace `git` with `gitMinimal`
Date: Sat, 04 Jan 2025 16:35:29 +0000
Message-ID: <370895.patch.2a4bb2ea5933@nixpkgs.nixlore.dev>
In-Reply-To: <370895@nixpkgs.nixlore.dev>
References: <370895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370895/commits/2a4bb2ea5933144c609326335cf1420a6cf2e246
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/pypass/default.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pypass/default.nix b/pkgs/development/python-modules/pypass/default.nix
index 1b9dc08d6720..d1581e898547 100644
--- a/pkgs/development/python-modules/pypass/default.nix
+++ b/pkgs/development/python-modules/pypass/default.nix
@@ -5,7 +5,7 @@
   click,
   colorama,
   fetchPypi,
-  git,
+  gitMinimal,
   gnugrep,
   gnupg,
   pbr,
@@ -34,7 +34,7 @@ buildPythonPackage rec {
   patches = [
     (substituteAll {
       src = ./mark-executables.patch;
-      git_exec = "${git}/bin/git";
+      git_exec = "${gitMinimal}/bin/git";
       grep_exec = "${gnugrep}/bin/grep";
       gpg_exec = "${gnupg}/bin/gpg2";
       tree_exec = "${tree}/bin/tree";
@@ -57,15 +57,18 @@ buildPythonPackage rec {
     pexpect
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    gitMinimal
+    pytestCheckHook
+  ];
 
   # Configuration so that the tests work
   preCheck = ''
     export HOME=$(mktemp -d)
     export GNUPGHOME=pypass/tests/gnupg
-    ${git}/bin/git config --global user.email "nix-builder@nixos.org"
-    ${git}/bin/git config --global user.name "Nix Builder"
-    ${git}/bin/git config --global pull.ff only
+    git config --global user.email "nix-builder@nixos.org"
+    git config --global user.name "Nix Builder"
+    git config --global pull.ff only
     make setup_gpg
   '';
 
