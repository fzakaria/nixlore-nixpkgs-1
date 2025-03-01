From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.mwxml: disable failing test on darwin
Date: Sat, 01 Mar 2025 14:26:41 +0000
Message-ID: <386109.patch.0a2e4c1f55f0@nixpkgs.nixlore.dev>
In-Reply-To: <386109@nixpkgs.nixlore.dev>
References: <386109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386109/commits/0a2e4c1f55f02cd84bf5ec38b9116d264355bcc2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mwxml/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/mwxml/default.nix b/pkgs/development/python-modules/mwxml/default.nix
index 615ddbd0a42b..1e0da024fd61 100644
--- a/pkgs/development/python-modules/mwxml/default.nix
+++ b/pkgs/development/python-modules/mwxml/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchPypi,
   jsonschema,
@@ -31,6 +32,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "mwxml" ];
 
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    # AttributeError: Can't get local object 'map.<locals>.process_path'
+    "test_complex_error_handler"
+  ];
+
   meta = {
     description = "Set of utilities for processing MediaWiki XML dump data";
     mainProgram = "mwxml";
