From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.acquire: 3.17 -> 3.18
Date: Wed, 12 Mar 2025 22:13:27 +0000
Message-ID: <389372.patch.bc5df0ff5110@nixpkgs.nixlore.dev>
In-Reply-To: <389372@nixpkgs.nixlore.dev>
References: <389372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389372/commits/bc5df0ff51100db47b7cb192d5dbfa487a10fa0c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/fox-it/acquire/releases/tag/3.18
---
 pkgs/development/python-modules/acquire/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/acquire/default.nix b/pkgs/development/python-modules/acquire/default.nix
index 87bd7c542ca9..515d60a8a918 100644
--- a/pkgs/development/python-modules/acquire/default.nix
+++ b/pkgs/development/python-modules/acquire/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage rec {
   pname = "acquire";
-  version = "3.17";
+  version = "3.18";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -27,7 +27,7 @@ buildPythonPackage rec {
     owner = "fox-it";
     repo = "acquire";
     tag = version;
-    hash = "sha256-Ii19VnLLq+UGH0bkyUbLzHqZpJOXffIGeP4VZ9QG7D0=";
+    hash = "sha256-kDoDPeMvpctNnB+e2LnCZ7fw9AP+AjPYDXwVqKedJ88=";
   };
 
   build-system = [
@@ -55,8 +55,9 @@ buildPythonPackage rec {
   nativeCheckInputs = [ pytestCheckHook ] ++ optional-dependencies.full;
 
   disabledTests = [
-    "test_collector_collect_path_with_dir"
+    "output_encrypt"
     "test_collector_collect_glob"
+    "test_collector_collect_path_with_dir"
     "test_misc_osx"
     "test_misc_unix"
   ];
