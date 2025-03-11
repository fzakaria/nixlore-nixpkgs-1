From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpt-cli: 0.3.2 -> 0.4.0
Date: Tue, 11 Mar 2025 14:44:19 +0000
Message-ID: <388995.patch.342ed9642020@nixpkgs.nixlore.dev>
In-Reply-To: <388995@nixpkgs.nixlore.dev>
References: <388995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388995/commits/342ed9642020819d78ce9fa22ea6fbabf4e07c79
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kharvd/gpt-cli/compare/refs/tags/v0.3.2...v0.4.0

Changelog: https://github.com/kharvd/gpt-cli/releases/tag/vv0.4.0
---
 pkgs/by-name/gp/gpt-cli/package.nix | 43 +++++++++++++++--------------
 1 file changed, 22 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/gp/gpt-cli/package.nix b/pkgs/by-name/gp/gpt-cli/package.nix
index 427587502ff0..05612d02cba4 100644
--- a/pkgs/by-name/gp/gpt-cli/package.nix
+++ b/pkgs/by-name/gp/gpt-cli/package.nix
@@ -2,39 +2,28 @@
   lib,
   python3Packages,
   fetchFromGitHub,
-  stdenv,
-  python3,
+  versionCheckHook,
 }:
 python3Packages.buildPythonApplication rec {
   pname = "gpt-cli";
-  version = "0.3.2";
-  format = "pyproject";
-
-  SHELL = "${stdenv.shell}";
+  version = "0.4.0";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kharvd";
     repo = "gpt-cli";
     tag = "v${version}";
-    hash = "sha256-Zmqhdh+XMvJ3bhW+qkQOJT3nf+8luv7aJGW6xJSPuns=";
+    hash = "sha256-VUDkY0r1/2kSJ0afEIsuWg6JSZpKPVuRgUcmoucWBps=";
   };
 
-  pythonRelaxDeps = [
-    "anthropic"
-    "black"
-    "google-generativeai"
-    "openai"
-    "pydantic"
-    "attrs"
-  ];
-
-  build-system = with python3.pkgs; [
+  build-system = with python3Packages; [
     pip
     setuptools
-    wheel
   ];
 
-  dependencies = with python3.pkgs; [
+  pythonRelaxDeps = true;
+
+  dependencies = with python3Packages; [
     anthropic
     attrs
     black
@@ -42,18 +31,30 @@ python3Packages.buildPythonApplication rec {
     google-generativeai
     openai
     prompt-toolkit
+    pydantic
     pytest
     pyyaml
     rich
     typing-extensions
-    pydantic
   ];
 
+  nativeCheckInputs =
+    with python3Packages;
+    [
+      pytestCheckHook
+    ]
+    ++ [
+      versionCheckHook
+    ];
+  versionCheckProgram = "${placeholder "out"}/bin/gpt";
+  versionCheckProgramArg = "--version";
+
   meta = {
     description = "Command-line interface for ChatGPT, Claude and Bard";
     homepage = "https://github.com/kharvd/gpt-cli";
-    changelog = "https://github.com/kharvd/gpt-cli/releases/tag/v${src.tag}";
+    changelog = "https://github.com/kharvd/gpt-cli/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ _404wolf ];
+    mainProgram = "gpt";
   };
 }
