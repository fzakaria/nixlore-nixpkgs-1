From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pdoc: 14.7.0 -> 15.0.0
Date: Thu, 17 Oct 2024 14:23:57 +0000
Message-ID: <349291.patch.d8720e0fa84e@nixpkgs.nixlore.dev>
In-Reply-To: <349291@nixpkgs.nixlore.dev>
References: <349291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349291/commits/d8720e0fa84ee55091551a6897a828acb49ea25d
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mitmproxy/pdoc/compare/v14.7.0...v15.0.0

Changelog: https://github.com/mitmproxy/pdoc/blob/v14.7.0/CHANGELOG.md
---
 pkgs/development/python-modules/pdoc/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pdoc/default.nix b/pkgs/development/python-modules/pdoc/default.nix
index f979e9b7510b..a372d124ac3a 100644
--- a/pkgs/development/python-modules/pdoc/default.nix
+++ b/pkgs/development/python-modules/pdoc/default.nix
@@ -8,15 +8,15 @@
   pdoc-pyo3-sample-library,
   pygments,
   markupsafe,
-  astunparse,
   pytestCheckHook,
   hypothesis,
+  nix-update-script,
 }:
 
 buildPythonPackage rec {
   pname = "pdoc";
-  version = "14.7.0";
-  disabled = pythonOlder "3.8";
+  version = "15.0.0";
+  disabled = pythonOlder "3.9";
 
   pyproject = true;
 
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "mitmproxy";
     repo = "pdoc";
     rev = "v${version}";
-    hash = "sha256-U6gLEuyKvGGP5yKXb+bWDGJqmHTdPYLLPgHLVySAJ6I=";
+    hash = "sha256-6XEcHhaKkxY/FU748f+OsTcSgrM4iQTmJAL8rJ3EqnY=";
   };
 
   nativeBuildInputs = [ setuptools ];
@@ -33,7 +33,7 @@ buildPythonPackage rec {
     jinja2
     pygments
     markupsafe
-  ] ++ lib.optional (pythonOlder "3.9") astunparse;
+  ];
 
   nativeCheckInputs = [
     pytestCheckHook
@@ -54,6 +54,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pdoc" ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     changelog = "https://github.com/mitmproxy/pdoc/blob/${src.rev}/CHANGELOG.md";
     homepage = "https://pdoc.dev/";
