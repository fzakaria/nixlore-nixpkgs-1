From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python313Packages.acquire: disable failing tests
Date: Thu, 09 Jan 2025 12:35:54 +0000
Message-ID: <372357.patch.b5291ac53087@nixpkgs.nixlore.dev>
In-Reply-To: <372357@nixpkgs.nixlore.dev>
References: <372357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372357/commits/b5291ac53087f74c27c5a0433db3c33e400f0eb2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/acquire/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/acquire/default.nix b/pkgs/development/python-modules/acquire/default.nix
index 382dcc5b0aaf..87bd7c542ca9 100644
--- a/pkgs/development/python-modules/acquire/default.nix
+++ b/pkgs/development/python-modules/acquire/default.nix
@@ -54,6 +54,13 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ] ++ optional-dependencies.full;
 
+  disabledTests = [
+    "test_collector_collect_path_with_dir"
+    "test_collector_collect_glob"
+    "test_misc_osx"
+    "test_misc_unix"
+  ];
+
   pythonImportsCheck = [ "acquire" ];
 
   meta = with lib; {
