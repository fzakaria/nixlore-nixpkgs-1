From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] python3Packages.cython: use fetchFromGitHub instead of fetchPypi
Date: Sun, 08 Sep 2024 19:28:05 +0000
Message-ID: <340579.patch.eddadbf80f94@nixpkgs.nixlore.dev>
In-Reply-To: <340579@nixpkgs.nixlore.dev>
References: <340579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340579/commits/eddadbf80f9464fc317030006452c11d3df96208
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cython/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/cython/default.nix b/pkgs/development/python-modules/cython/default.nix
index bd32e5b250f9..b2ec85b7e02a 100644
--- a/pkgs/development/python-modules/cython/default.nix
+++ b/pkgs/development/python-modules/cython/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   gdb,
   ncurses,
   numpy,
@@ -17,10 +17,11 @@ buildPythonPackage rec {
   version = "3.0.11";
   pyproject = true;
 
-  src = fetchPypi {
-    pname = "cython";
-    inherit version;
-    hash = "sha256-cUbdKvhoK0ymEzGFHmrrzp/lFY51MAND+AwHyoCx+v8=";
+  src = fetchFromGitHub {
+    owner = "cython";
+    repo = "cython";
+    rev = version;
+    hash = "sha256-ZyDNv95eS9YrVHIh5C/Xq8OvfX1cnI3f9GjA+OfaONA=";
   };
 
   build-system = [
