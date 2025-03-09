From: "Mohamed Laradji" <mlaradji@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.pyipv8: 3.0.0 -> 3.0.2197-unstable-2025-07-29
Date: Sun, 09 Mar 2025 00:56:10 +0000
Message-ID: <388333.patch.fc5ac6f3aeb1@nixpkgs.nixlore.dev>
In-Reply-To: <388333@nixpkgs.nixlore.dev>
References: <388333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388333/commits/fc5ac6f3aeb1f2f352b2ec128e72663c9b2b8783
X-GitHub-Login: mlaradji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyipv8/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyipv8/default.nix b/pkgs/development/python-modules/pyipv8/default.nix
index cca3f6fef912..55e65a97679a 100644
--- a/pkgs/development/python-modules/pyipv8/default.nix
+++ b/pkgs/development/python-modules/pyipv8/default.nix
@@ -2,6 +2,7 @@
   lib,
   fetchPypi,
   buildPythonPackage,
+  fetchFromGitHub,
   cryptography,
   libnacl,
   aiohttp,
@@ -16,12 +17,14 @@
 
 buildPythonPackage rec {
   pname = "pyipv8";
-  version = "3.0.0";
+  version = "3.0.2197-unstable-2025-07-29";
   format = "setuptools";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-e8HoKKA1s93LbmvHs7gJqmCcuZZ9REenBwxKJFR6wjM=";
+  src = fetchFromGitHub {
+    owner = "tribler";
+    repo = "py-ipv8";
+    rev = "db39b85f4c28880dee24d1b59d8eae8ca8b9c03d";
+    hash = "sha256-VIcBPzpK8Cdaz/dRp9QK/MtK41jm8rs/pxnLS716FNM=";
   };
 
   propagatedBuildInputs = [
