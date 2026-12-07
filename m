From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.wand: fix tests with ImageMagick 7.1.2-37
Date: Mon, 07 Dec 2026 07:54:32 +0000
Message-ID: <598650.patch.f153b34f7f98@nixpkgs.nixlore.dev>
In-Reply-To: <598650@nixpkgs.nixlore.dev>
References: <598650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598650/commits/f153b34f7f98eb25042baae82e039d92ff006b6f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wand/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/wand/default.nix b/pkgs/development/python-modules/wand/default.nix
index ac352ed8698b..c1bb243bf103 100644
--- a/pkgs/development/python-modules/wand/default.nix
+++ b/pkgs/development/python-modules/wand/default.nix
@@ -3,6 +3,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   imagemagickBig,
   pytestCheckHook,
   setuptools,
@@ -20,6 +21,14 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-Ckoa1d9Nh5tSQVmrcCkI/Xn/dEYaj/6gyMPnmO/Joao=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "imagemagick-7.1.2-37-compat.patch";
+      url = "https://github.com/emcconville/wand/commit/5478d93006ebeaec67cc38f105b3a7a7bb116c6a.patch";
+      hash = "sha256-ycAWZDNNSNYo4Z6To5WH+L3oCFS+pBYxMTVyV1lhkEU=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace wand/api.py --replace-fail \
       "magick_home = os.environ.get('MAGICK_HOME')" \
