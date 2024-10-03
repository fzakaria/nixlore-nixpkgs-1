From: "ocfox" <i@ocfox.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dosage: format
Date: Thu, 03 Oct 2024 02:25:53 +0000
Message-ID: <346046.patch.21bc39e8915f@nixpkgs.nixlore.dev>
In-Reply-To: <346046@nixpkgs.nixlore.dev>
References: <346046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346046/commits/21bc39e8915f552ace90a62484e2af9e48220ea2
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/dosage/default.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/graphics/dosage/default.nix b/pkgs/applications/graphics/dosage/default.nix
index 3b222d06d085..56a128f2246c 100644
--- a/pkgs/applications/graphics/dosage/default.nix
+++ b/pkgs/applications/graphics/dosage/default.nix
@@ -1,4 +1,8 @@
-{ lib, python3Packages, fetchPypi }:
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+}:
 
 python3Packages.buildPythonApplication rec {
   pname = "dosage";
@@ -12,13 +16,20 @@ python3Packages.buildPythonApplication rec {
   pyproject = true;
 
   nativeCheckInputs = with python3Packages; [
-    pytestCheckHook pytest-xdist responses
+    pytestCheckHook
+    pytest-xdist
+    responses
   ];
 
   build-system = [ python3Packages.setuptools-scm ];
 
   dependencies = with python3Packages; [
-    colorama imagesize lxml requests six platformdirs
+    colorama
+    imagesize
+    lxml
+    requests
+    six
+    platformdirs
   ];
 
   disabledTests = [
