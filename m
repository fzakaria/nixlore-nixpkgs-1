From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.sphinx-markdown-builder: fix tests
Date: Wed, 14 May 2025 19:40:52 +0000
Message-ID: <407141.patch.6189f361c000@nixpkgs.nixlore.dev>
In-Reply-To: <407141@nixpkgs.nixlore.dev>
References: <407141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407141/commits/6189f361c000d11ede661b4bbd95acf7b4ba05b2
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sphinx-markdown-builder/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/sphinx-markdown-builder/default.nix b/pkgs/development/python-modules/sphinx-markdown-builder/default.nix
index f18be6f09f46..9238b0c5c38b 100644
--- a/pkgs/development/python-modules/sphinx-markdown-builder/default.nix
+++ b/pkgs/development/python-modules/sphinx-markdown-builder/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   nix-update-script,
+  fetchpatch2,
 
   # build system
   setuptools,
@@ -42,6 +43,15 @@ buildPythonPackage rec {
     hash = "sha256-dPMOOG3myh9i2ez9uhasqLnlV0BEsE9CHEbZ57VWzAo=";
   };
 
+  patches = [
+    # FIX: tests (remove with the next release)
+    # https://github.com/liran-funaro/sphinx-markdown-builder/issues/32
+    (fetchpatch2 {
+      url = "https://github.com/liran-funaro/sphinx-markdown-builder/commit/967edca036a73f7644251abd52a5da8451a10dd4.patch";
+      hash = "sha256-FGMYzd5k3Q0UvOccCvUSW3y6gor+AUncj2qv38xyOp4=";
+    })
+  ];
+
   build-system = [
     setuptools
     wheel
