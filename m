From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gallery-dl: 1.27.6 -> 1.27.7
Date: Tue, 05 Nov 2024 14:27:05 +0000
Message-ID: <353839.patch.1d55ba221c00@nixpkgs.nixlore.dev>
In-Reply-To: <353839@nixpkgs.nixlore.dev>
References: <353839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353839/commits/1d55ba221c00d184a42cc02397d56be3ffdc0221
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/mikf/gallery-dl/blob/v1.27.7/CHANGELOG.md
(cherry picked from commit 05f80699b95eb8a1db832debc490bfeb65a7bc5d)
---
 pkgs/applications/misc/gallery-dl/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/gallery-dl/default.nix b/pkgs/applications/misc/gallery-dl/default.nix
index ac8e15d38908..590ce86a52e7 100644
--- a/pkgs/applications/misc/gallery-dl/default.nix
+++ b/pkgs/applications/misc/gallery-dl/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonApplication rec {
   pname = "gallery-dl";
-  version = "1.27.6";
+  version = "1.27.7";
   format = "setuptools";
 
   src = fetchPypi {
     inherit version;
     pname = "gallery_dl";
-    hash = "sha256-bxh15aZIupTaHnYM65MAYuYtKx0z2OIQl3WKEU1gO4Q=";
+    hash = "sha256-9YcxD7AH4U2dOhAiUnknwwGFy9pplFFQ7Rn4cOvDdEc=";
   };
 
   propagatedBuildInputs = [
@@ -26,6 +26,11 @@ buildPythonApplication rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  disabledTests = [
+    # requires network access
+    "test_init"
+  ];
+
   pytestFlagsArray = [
     # requires network access
     "--ignore=test/test_results.py"
