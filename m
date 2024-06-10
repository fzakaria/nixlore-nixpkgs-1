From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.tensordict: fetch patch providing python 3.12 support
Date: Mon, 10 Jun 2024 06:32:21 +0000
Message-ID: <318711.patch.0f9248b377ca@nixpkgs.nixlore.dev>
In-Reply-To: <318711@nixpkgs.nixlore.dev>
References: <318711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318711/commits/0f9248b377ca9ee8e5623e428317f284525a95b4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tensordict/default.nix            | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/tensordict/default.nix b/pkgs/development/python-modules/tensordict/default.nix
index 2fa2944a916d..27c0c7d6cf5d 100644
--- a/pkgs/development/python-modules/tensordict/default.nix
+++ b/pkgs/development/python-modules/tensordict/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   pythonOlder,
   fetchFromGitHub,
+  fetchpatch,
   setuptools,
   torch,
   wheel,
@@ -12,7 +13,6 @@
   h5py,
   pytestCheckHook,
   stdenv,
-  pythonAtLeast,
 }:
 
 buildPythonPackage rec {
@@ -29,6 +29,14 @@ buildPythonPackage rec {
     hash = "sha256-wKEzNaaazGEkoElzp93RIlq/r5uRUdM7UyDy/DygIEc=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "python312-support";
+      url = "https://github.com/pytorch/tensordict/commit/2de45fd1016ec3bb01beb993cbd87083288f4208.patch";
+      hash = "sha256-QvAaJU6/zSscA1ebjKcnEULMufZYkmUVDx4rEnxfaoA=";
+    })
+  ];
+
   build-system = [
     setuptools
     torch
@@ -76,7 +84,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/pytorch/tensordict";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ GaetanLepage ];
-    # No python 3.12 support yet: https://github.com/pytorch/rl/issues/2035
-    broken = pythonAtLeast "3.12";
   };
 }
