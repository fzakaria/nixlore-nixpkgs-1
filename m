From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] updog: modernize
Date: Fri, 30 May 2025 22:02:46 +0000
Message-ID: <412491.patch.d9e4dd24f243@nixpkgs.nixlore.dev>
In-Reply-To: <412491@nixpkgs.nixlore.dev>
References: <412491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412491/commits/d9e4dd24f243d247ad29b0ce4952d2b2af01cf74
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/up/updog/package.nix | 34 ++++++++++++++++++++-----------
 1 file changed, 22 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/up/updog/package.nix b/pkgs/by-name/up/updog/package.nix
index 772dcf8b8788..af3b627f4c4b 100644
--- a/pkgs/by-name/up/updog/package.nix
+++ b/pkgs/by-name/up/updog/package.nix
@@ -1,19 +1,27 @@
 {
   lib,
   python3Packages,
-  fetchPypi,
+  fetchFromGitHub,
+  versionCheckHook,
 }:
 
 python3Packages.buildPythonApplication rec {
   pname = "updog";
   version = "1.4";
+  pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "7n/ddjF6eJklo+T79+/zBxSHryebc2W9gxwxsb2BbF4=";
+  src = fetchFromGitHub {
+    owner = "sc0tfree";
+    repo = "updog";
+    tag = version;
+    hash = "sha256-e6J4Cbe9ZRb+nDMi6uxwP2ZggbNDyKysQC+IcKCDtIw=";
   };
 
-  propagatedBuildInputs = with python3Packages; [
+  build-system = [
+    python3Packages.setuptools
+  ];
+
+  dependencies = with python3Packages; [
     colorama
     flask
     flask-httpauth
@@ -21,15 +29,17 @@ python3Packages.buildPythonApplication rec {
     pyopenssl
   ];
 
-  checkPhase = ''
-    $out/bin/updog --help > /dev/null
-  '';
+  nativeCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  # no python tests
 
-  meta = with lib; {
-    description = "Updog is a replacement for Python's SimpleHTTPServer";
+  meta = {
+    description = "Replacement for Python's SimpleHTTPServer";
     mainProgram = "updog";
     homepage = "https://github.com/sc0tfree/updog";
-    license = licenses.mit;
-    maintainers = with maintainers; [ ethancedwards8 ];
+    changelog = "https://github.com/sc0tfree/updog/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
   };
 }
