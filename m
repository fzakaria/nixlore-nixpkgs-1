From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] todoman: modernize
Date: Mon, 14 Oct 2024 13:59:42 +0000
Message-ID: <348537.patch.ccf534f22197@nixpkgs.nixlore.dev>
In-Reply-To: <348537@nixpkgs.nixlore.dev>
References: <348537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348537/commits/ccf534f22197d482c11bf162c2f5d7aeb6ea07e1
X-GitHub-Login: yuanwang-wf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/todoman/default.nix | 38 ++++++++++----------
 1 file changed, 20 insertions(+), 18 deletions(-)

diff --git a/pkgs/applications/office/todoman/default.nix b/pkgs/applications/office/todoman/default.nix
index f5f18b7b66b0..75adb0425cc9 100644
--- a/pkgs/applications/office/todoman/default.nix
+++ b/pkgs/applications/office/todoman/default.nix
@@ -1,30 +1,32 @@
-{ lib
-, fetchFromGitHub
-, glibcLocales
-, installShellFiles
-, jq
-, python3
+{
+  fetchFromGitHub,
+  installShellFiles,
+  jq,
+  lib,
+  python3,
 }:
 
 python3.pkgs.buildPythonApplication rec {
   pname = "todoman";
   version = "4.4.0";
-  format = "pyproject";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pimutils";
-    repo = pname;
+    repo = "todoman";
     rev = "refs/tags/v${version}";
     hash = "sha256-5tQaNT6QVN9mxa9t6OvMux4ZGy4flUqszTAwet2QL0w=";
   };
 
   nativeBuildInputs = [
     installShellFiles
-  ] ++ (with python3.pkgs; [
+  ];
+
+  build-system = with python3.pkgs; [
     setuptools-scm
-  ]);
+  ];
 
-  propagatedBuildInputs = with python3.pkgs; [
+  dependencies = with python3.pkgs; [
     atomicwrites
     click
     click-log
@@ -40,17 +42,12 @@ python3.pkgs.buildPythonApplication rec {
   ];
 
   nativeCheckInputs = with python3.pkgs; [
-    flake8
-    flake8-import-order
     freezegun
     hypothesis
     pytestCheckHook
-    glibcLocales
     pytest-cov-stub
   ];
 
-  LC_ALL = "en_US.UTF-8";
-
   postInstall = ''
     installShellCompletion --bash contrib/completion/bash/_todo
     substituteInPlace contrib/completion/zsh/_todo --replace "jq " "${lib.getExe jq} "
@@ -88,9 +85,14 @@ python3.pkgs.buildPythonApplication rec {
       now.
       Unsupported fields may not be shown but are never deleted or altered.
     '';
-    changelog = "https://todoman.readthedocs.io/en/stable/changelog.html#v${builtins.replaceStrings ["."] ["-"] version}";
+    changelog = "https://todoman.readthedocs.io/en/stable/changelog.html#v${
+      builtins.replaceStrings [ "." ] [ "-" ] version
+    }";
     license = lib.licenses.isc;
-    maintainers = with lib.maintainers; [ leenaars antonmosich ];
+    maintainers = with lib.maintainers; [
+      leenaars
+      antonmosich
+    ];
     mainProgram = "todo";
   };
 }
