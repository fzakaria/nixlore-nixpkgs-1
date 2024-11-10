From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.doc8: fix build
Date: Sun, 10 Nov 2024 20:41:09 +0000
Message-ID: <355059.patch.c0306c041176@nixpkgs.nixlore.dev>
In-Reply-To: <355059@nixpkgs.nixlore.dev>
References: <355059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355059/commits/c0306c04117644fc8cabb9972acd10c464723e36
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/doc8/default.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/pkgs/development/python-modules/doc8/default.nix b/pkgs/development/python-modules/doc8/default.nix
index 1fcdb4f8f701..566a60d47f2e 100644
--- a/pkgs/development/python-modules/doc8/default.nix
+++ b/pkgs/development/python-modules/doc8/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   chardet,
   docutils,
-  fetchpatch,
   fetchPypi,
   pbr,
   pygments,
@@ -27,15 +26,6 @@ buildPythonPackage rec {
     hash = "sha256-EiXzAUThzJfjiNuvf+PpltKJdHOlOm2uJo3d4hw1S5g=";
   };
 
-  patches = [
-    # https://github.com/PyCQA/doc8/pull/146
-    (fetchpatch {
-      name = "remove-setuptools-scm-git-archive.patch";
-      url = "https://github.com/PyCQA/doc8/commit/06416e95041db92e4295b13ab596351618f6b32e.patch";
-      hash = "sha256-IIE3cDNOx+6RLjidGrokyazaX7MOVbMKUb7yQIM5sI0=";
-    })
-  ];
-
   nativeBuildInputs = [
     setuptools-scm
     wheel
