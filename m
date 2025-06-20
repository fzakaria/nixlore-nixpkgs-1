From: "Niklas Halonen" <niklas.halonen@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] leanblueprint: add tests
Date: Fri, 20 Jun 2025 18:23:15 +0000
Message-ID: <418490.patch.b00f82c85696@nixpkgs.nixlore.dev>
In-Reply-To: <418490@nixpkgs.nixlore.dev>
References: <418490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418490/commits/b00f82c85696415e28c58f6347c945c95627b8b5
X-GitHub-Login: xhalo32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a sample blueprint and derivation to ensure expected files are created by the web and pdf subcommand of the tool.
---
 .../python-modules/leanblueprint/default.nix  |  6 +-
 .../tests/blueprint/src/content/test.tex      |  5 ++
 .../tests/blueprint/src/latexmkrc             |  3 +
 .../tests/blueprint/src/plastex.cfg           |  5 ++
 .../tests/blueprint/src/print.tex             | 11 ++++
 .../leanblueprint/tests/blueprint/src/web.tex | 10 +++
 .../leanblueprint/tests/simple-blueprint.nix  | 62 +++++++++++++++++++
 7 files changed, 101 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/leanblueprint/tests/blueprint/src/content/test.tex
 create mode 100644 pkgs/development/python-modules/leanblueprint/tests/blueprint/src/latexmkrc
 create mode 100644 pkgs/development/python-modules/leanblueprint/tests/blueprint/src/plastex.cfg
 create mode 100644 pkgs/development/python-modules/leanblueprint/tests/blueprint/src/print.tex
 create mode 100644 pkgs/development/python-modules/leanblueprint/tests/blueprint/src/web.tex
 create mode 100644 pkgs/development/python-modules/leanblueprint/tests/simple-blueprint.nix

diff --git a/pkgs/development/python-modules/leanblueprint/default.nix b/pkgs/development/python-modules/leanblueprint/default.nix
index 20bbc5cc1035..e8f10b13050d 100644
--- a/pkgs/development/python-modules/leanblueprint/default.nix
+++ b/pkgs/development/python-modules/leanblueprint/default.nix
@@ -1,7 +1,9 @@
 {
   lib,
+  pkgs,
   buildPythonPackage,
   fetchFromGitHub,
+  callPackage,
 
   # build-system
   setuptools,
@@ -45,8 +47,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "leanblueprint" ];
 
+  passthru.tests.simple-blueprint = callPackage ./tests/simple-blueprint.nix { };
+
   meta = {
-    description = "This plasTeX plugin allowing to write blueprints for Lean 4 projects";
+    description = "A plasTeX plugin allowing to write blueprints for Lean 4 projects";
     homepage = "https://github.com/PatrickMassot/leanblueprint";
     maintainers = with lib.maintainers; [ niklashh ];
     license = lib.licenses.asl20;
diff --git a/pkgs/development/python-modules/leanblueprint/tests/blueprint/src/content/test.tex b/pkgs/development/python-modules/leanblueprint/tests/blueprint/src/content/test.tex
new file mode 100644
index 000000000000..7add38edd7d6
--- /dev/null
+++ b/pkgs/development/python-modules/leanblueprint/tests/blueprint/src/content/test.tex
@@ -0,0 +1,5 @@
+\chapter{Test Chapter}
+
+\begin{theorem}\label{def:one_add_one_eq_two}\lean{one_add_one_eq_two}\leanok
+  $1 + 1 = 2$
+\end{theorem}
diff --git a/pkgs/development/python-modules/leanblueprint/tests/blueprint/src/latexmkrc b/pkgs/development/python-modules/leanblueprint/tests/blueprint/src/latexmkrc
new file mode 100644
index 000000000000..23fa5daeba21
--- /dev/null
+++ b/pkgs/development/python-modules/leanblueprint/tests/blueprint/src/latexmkrc
@@ -0,0 +1,3 @@
+$pdf_mode = 1;
+$pdflatex = 'pdflatex';
+@default_files = ('print.tex');
\ No newline at end of file
diff --git a/pkgs/development/python-modules/leanblueprint/tests/blueprint/src/plastex.cfg b/pkgs/development/python-modules/leanblueprint/tests/blueprint/src/plastex.cfg
new file mode 100644
index 000000000000..590249ca724e
--- /dev/null
+++ b/pkgs/development/python-modules/leanblueprint/tests/blueprint/src/plastex.cfg
@@ -0,0 +1,5 @@
+[general]
+plugins=plastexdepgraph  plastexshowmore  leanblueprint
+
+[files]
+directory=../web/
diff --git a/pkgs/development/python-modules/leanblueprint/tests/blueprint/src/print.tex b/pkgs/development/python-modules/leanblueprint/tests/blueprint/src/print.tex
new file mode 100644
index 000000000000..80da73c22d3b
--- /dev/null
+++ b/pkgs/development/python-modules/leanblueprint/tests/blueprint/src/print.tex
@@ -0,0 +1,11 @@
+\documentclass[a4paper]{report}
+\newtheorem{theorem}{Theorem}[chapter]
+\newcommand{\lean}[1]{}
+\newcommand{\leanok}{}
+
+\title{Leanblueprint Test}
+
+\begin{document}
+\maketitle
+\input{content/test.tex}
+\end{document}
\ No newline at end of file
diff --git a/pkgs/development/python-modules/leanblueprint/tests/blueprint/src/web.tex b/pkgs/development/python-modules/leanblueprint/tests/blueprint/src/web.tex
new file mode 100644
index 000000000000..7d1dde54a4ea
--- /dev/null
+++ b/pkgs/development/python-modules/leanblueprint/tests/blueprint/src/web.tex
@@ -0,0 +1,10 @@
+\documentclass[a4paper]{report}
+\usepackage[showmore, dep_graph]{blueprint}
+\newtheorem{theorem}{Theorem}[chapter]
+
+\title{Leanblueprint Test}
+
+\begin{document}
+\maketitle
+\input{content/test.tex}
+\end{document}
\ No newline at end of file
diff --git a/pkgs/development/python-modules/leanblueprint/tests/simple-blueprint.nix b/pkgs/development/python-modules/leanblueprint/tests/simple-blueprint.nix
new file mode 100644
index 000000000000..2f39a45da137
--- /dev/null
+++ b/pkgs/development/python-modules/leanblueprint/tests/simple-blueprint.nix
@@ -0,0 +1,62 @@
+{
+  stdenv,
+
+  # dependencies
+  git,
+  texlive,
+  texlivePackages,
+
+  leanblueprint,
+}:
+stdenv.mkDerivation {
+  name = "leanblueprint-test";
+  src = ./blueprint/src;
+
+  nativeBuildInputs = [
+    leanblueprint
+    git
+    texlive.combined.scheme-small
+    texlivePackages.latexmk
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    # A git repository is required by leanblueprint
+    git init
+
+    # A lakefile is required by leanblueprint
+    echo > lakefile.lean
+
+    # Copy minimal blueprint
+    mkdir -p blueprint/src
+    cp -r $src/. blueprint/src
+
+    leanblueprint web
+    leanblueprint pdf
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out
+    cp -r blueprint/web $out
+    cp -r blueprint/print $out
+    runHook postInstall
+  '';
+
+  checkPhase = ''
+    runHook preCheck
+    grep -q "Leanblueprint Test" $out/web/index.html
+    grep -q "Test Chapter" $out/web/index.html
+    grep -q "Test Chapter" $out/web/sect0001.html
+    grep -q "def:one_add_one_eq_two" $out/web/sect0001.html
+    grep -q "sect0001.html#def:one_add_one_eq_two" $out/web/dep_graph_document.html
+    test -d $out/web/js
+    test -d $out/web/styles
+
+    test -f $out/print/print.pdf
+    runHook postCheck
+  '';
+}
