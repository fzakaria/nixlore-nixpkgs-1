From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.fnv-hash-fast: 1.0.2 -> 1.1.0
Date: Sat, 11 Jan 2025 20:05:37 +0000
Message-ID: <373021.patch.bfc0f107c503@nixpkgs.nixlore.dev>
In-Reply-To: <373021@nixpkgs.nixlore.dev>
References: <373021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373021/commits/bfc0f107c5030674fdb4343cfe39a9b673b8c29c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bdraco/fnv-hash-fast/compare/refs/tags/v1.0.2...v1.1.0

Changelog: https://github.com/bdraco/fnv-hash-fast/blob/refs/tags/v1.1.0/CHANGELOG.md
---
 pkgs/development/python-modules/fnv-hash-fast/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fnv-hash-fast/default.nix b/pkgs/development/python-modules/fnv-hash-fast/default.nix
index eae74526e963..c0d23f5a9f1c 100644
--- a/pkgs/development/python-modules/fnv-hash-fast/default.nix
+++ b/pkgs/development/python-modules/fnv-hash-fast/default.nix
@@ -6,20 +6,21 @@
   poetry-core,
   setuptools,
   fnvhash,
+  pytest-codspeed,
   pytest-cov-stub,
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "fnv-hash-fast";
-  version = "1.0.2";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bdraco";
     repo = "fnv-hash-fast";
     tag = "v${version}";
-    hash = "sha256-kJQZnj1ja7cVZSDOuUI3rkNIvyH508wFKAvJ5XfwCNU=";
+    hash = "sha256-QkLCqIwzJebG3EOylbtB3jFG3bpA5KBUB9arM3Cpros=";
   };
 
   build-system = [
@@ -33,6 +34,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "fnv_hash_fast" ];
 
   nativeCheckInputs = [
+    pytest-codspeed
     pytest-cov-stub
     pytestCheckHook
   ];
