From: "tea" <tea@teatwig.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] cve-bin-tool: format with `nixfmt-rfc-style`
Date: Tue, 13 Aug 2024 16:03:54 +0000
Message-ID: <334423.patch.28a7588a9334@nixpkgs.nixlore.dev>
In-Reply-To: <334423@nixpkgs.nixlore.dev>
References: <334423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334423/commits/28a7588a9334b1b7090d4457a0ee3ad5fa1d77c4
X-GitHub-Login: Gordon-BP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c4b2816ead7d64be922a2418638a9fef35f9f2a2)
---
 pkgs/tools/security/cve-bin-tool/default.nix | 77 +++++++++-----------
 1 file changed, 35 insertions(+), 42 deletions(-)

diff --git a/pkgs/tools/security/cve-bin-tool/default.nix b/pkgs/tools/security/cve-bin-tool/default.nix
index e2b36b4edf96..65d38a29d1f6 100644
--- a/pkgs/tools/security/cve-bin-tool/default.nix
+++ b/pkgs/tools/security/cve-bin-tool/default.nix
@@ -1,34 +1,35 @@
-{ lib
-, buildPythonApplication
-, fetchFromGitHub
+{
+  lib,
+  buildPythonApplication,
+  fetchFromGitHub,
   # aiohttp[speedups]
-, aiodns
-, aiohttp
-, beautifulsoup4
-, brotlipy
-, cvss
-, distro
-, filetype
-, google-cloud-sdk
-, jinja2
-, jsonschema
-, lib4sbom
-, packageurl-python
-, packaging
-, plotly
-, pytestCheckHook
-, python-gnupg
-, pyyaml
-, requests
-, rich
-, rpmfile
-, setuptools
-, xmlschema
-, zstandard
-, reportlab
-, pip
-, testers
-, cve-bin-tool
+  aiodns,
+  aiohttp,
+  beautifulsoup4,
+  brotlipy,
+  cvss,
+  distro,
+  filetype,
+  google-cloud-sdk,
+  jinja2,
+  jsonschema,
+  lib4sbom,
+  packageurl-python,
+  packaging,
+  plotly,
+  pytestCheckHook,
+  python-gnupg,
+  pyyaml,
+  requests,
+  rich,
+  rpmfile,
+  setuptools,
+  xmlschema,
+  zstandard,
+  reportlab,
+  pip,
+  testers,
+  cve-bin-tool,
 }:
 
 buildPythonApplication rec {
@@ -73,22 +74,14 @@ buildPythonApplication rec {
   ];
 
   optional-dependencies = {
-    pdf = [
-      reportlab
-    ];
+    pdf = [ reportlab ];
   };
 
-  propagatedBuildInputs = [
-    pip
-  ];
+  propagatedBuildInputs = [ pip ];
 
-  nativeCheckInputs = [
-    pytestCheckHook
-  ] ++ lib.flatten (lib.attrValues optional-dependencies);
+  nativeCheckInputs = [ pytestCheckHook ] ++ lib.flatten (lib.attrValues optional-dependencies);
 
-  pythonImportsCheck = [
-    "cve_bin_tool"
-  ];
+  pythonImportsCheck = [ "cve_bin_tool" ];
 
   passthru.tests.version = testers.testVersion { package = cve-bin-tool; };
 
