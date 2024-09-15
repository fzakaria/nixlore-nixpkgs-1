From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] python3Packages.brotlicffi: fix cross, move to pyproject
Date: Sun, 15 Sep 2024 10:40:24 +0000
Message-ID: <342038.patch.dae9f4856bc7@nixpkgs.nixlore.dev>
In-Reply-To: <342038@nixpkgs.nixlore.dev>
References: <342038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342038/commits/dae9f4856bc78ac9485c7a6e9af0b9dace68f7ec
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This removes references to the build Python from the output,
checked via `nix path-info -r ./result`.
---
 .../python-modules/brotlicffi/default.nix            | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/brotlicffi/default.nix b/pkgs/development/python-modules/brotlicffi/default.nix
index 53c0280b56b3..cd9146fab7f6 100644
--- a/pkgs/development/python-modules/brotlicffi/default.nix
+++ b/pkgs/development/python-modules/brotlicffi/default.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   buildPythonPackage,
   pythonOlder,
+  setuptools,
   cffi,
   brotli,
 }:
@@ -10,7 +11,7 @@
 buildPythonPackage rec {
   pname = "brotlicffi";
   version = "1.1.0.0";
-  format = "setuptools";
+  pyproject = true;
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
@@ -20,11 +21,14 @@ buildPythonPackage rec {
     sha256 = "sha256-oW4y1WBJ7+4XwNwwSSR0qUqN03cZYXUYQ6EAwce9dzI=";
   };
 
-  buildInputs = [ brotli ];
+  build-system = [
+    setuptools
+    cffi
+  ];
 
-  propagatedNativeBuildInputs = [ cffi ];
+  buildInputs = [ brotli ];
 
-  propagatedBuildInputs = [ cffi ];
+  dependencies = [ cffi ];
 
   preBuild = ''
     export USE_SHARED_BROTLI=1
