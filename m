From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] litecli: 1.11.0 -> 1.12.3
Date: Thu, 07 Nov 2024 16:46:49 +0000
Message-ID: <354267.patch.d2e1e70038a0@nixpkgs.nixlore.dev>
In-Reply-To: <354267@nixpkgs.nixlore.dev>
References: <354267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354267/commits/d2e1e70038a054fb5168d67714cd39c7994fcc5b
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/litecli/package.nix | 40 +++++++++++++++++++----------
 1 file changed, 26 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/li/litecli/package.nix b/pkgs/by-name/li/litecli/package.nix
index 9a20f12c0f60..cece9764e1b5 100644
--- a/pkgs/by-name/li/litecli/package.nix
+++ b/pkgs/by-name/li/litecli/package.nix
@@ -1,24 +1,36 @@
-{ lib
-, python3Packages
-, fetchPypi
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
 }:
 
 python3Packages.buildPythonApplication rec {
   pname = "litecli";
-  version = "1.11.0";
+  version = "1.12.3";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-YW3mjYfSuxi/XmaetrWmjVuTfqgaitQ5wfUaJdHIH1Y=";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "dbcli";
+    repo = "litecli";
+    rev = "v${version}";
+    hash = "sha256-TPwzXfb4n6wTe6raQ5IowKdhGkKrf2pmSS2+Q03NKYk=";
   };
 
-  propagatedBuildInputs = with python3Packages; [
-    cli-helpers
-    click
-    configobj
-    prompt-toolkit
-    pygments
-    sqlparse
+  dependencies =
+    with python3Packages;
+    [
+      cli-helpers
+      click
+      configobj
+      prompt-toolkit
+      pygments
+      sqlparse
+    ]
+    ++ cli-helpers.optional-dependencies.styles;
+
+  build-system = with python3Packages; [
+    setuptools
   ];
 
   nativeCheckInputs = with python3Packages; [
