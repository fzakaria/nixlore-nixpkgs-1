From: "Yuxuan Shui" <yshuiv7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gguf: 0.6.0 -> 0.9.1
Date: Wed, 21 Aug 2024 09:15:36 +0000
Message-ID: <336294.patch.035abb86ca5d@nixpkgs.nixlore.dev>
In-Reply-To: <336294@nixpkgs.nixlore.dev>
References: <336294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336294/commits/035abb86ca5deb96ce98511d221fccdd7699d37e
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gguf/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/gguf/default.nix b/pkgs/development/python-modules/gguf/default.nix
index f0edfa48049f..64b96698cc62 100644
--- a/pkgs/development/python-modules/gguf/default.nix
+++ b/pkgs/development/python-modules/gguf/default.nix
@@ -5,26 +5,26 @@
   numpy,
   poetry-core,
   pythonOlder,
+  tqdm,
 }:
 buildPythonPackage rec {
   pname = "gguf";
-  version = "0.6.0";
+  version = "0.9.1";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-suIuq6KhBsGtFIGGoUrZ8pxCk1Fob+nXzhbfOaBgfmU=";
+    hash = "sha256-9ecJh+FbGcVF9qn3UztAM/swYzDrHzxclf0osUw/0zs=";
   };
 
   dependencies = [
     numpy
     poetry-core
+    tqdm
   ];
 
-  doCheck = false;
-
   meta = with lib; {
     description = "Module for writing binary files in the GGUF format";
     homepage = "https://ggml.ai/";
