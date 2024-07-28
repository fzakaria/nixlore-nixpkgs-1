From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.bx-python: Drop nose dependency
Date: Sun, 28 Jul 2024 23:13:31 +0000
Message-ID: <330744.patch.26df8e7d72dc@nixpkgs.nixlore.dev>
In-Reply-To: <330744@nixpkgs.nixlore.dev>
References: <330744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330744/commits/26df8e7d72dc4741424d6cd0e2208cafff6f098f
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bx-python/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bx-python/default.nix b/pkgs/development/python-modules/bx-python/default.nix
index 2ea260df66f8..14b801945006 100644
--- a/pkgs/development/python-modules/bx-python/default.nix
+++ b/pkgs/development/python-modules/bx-python/default.nix
@@ -7,7 +7,7 @@
   cython,
   zlib,
   python-lzo,
-  nose,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -30,10 +30,13 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     numpy
+  nativeCheckInputs = [
     python-lzo
+    pytestCheckHook
   ];
 
-  nativeCheckInputs = [ nose ];
+  # https://github.com/bxlab/bx-python/issues/101
+  doCheck = false;
 
   postInstall = ''
     cp -r scripts/* $out/bin
