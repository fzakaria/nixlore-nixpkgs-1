From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] faiss: fix build with swig 4.2
Date: Wed, 27 Dec 2023 07:04:33 +0000
Message-ID: <277049.patch.61443e9d9060@nixpkgs.nixlore.dev>
In-Reply-To: <277049@nixpkgs.nixlore.dev>
References: <277049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277049/commits/61443e9d9060c01a80797ebf539dd1c59008192b
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/science/math/faiss/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/libraries/science/math/faiss/default.nix b/pkgs/development/libraries/science/math/faiss/default.nix
index 9b7b4d268197..ac19356d1a73 100644
--- a/pkgs/development/libraries/science/math/faiss/default.nix
+++ b/pkgs/development/libraries/science/math/faiss/default.nix
@@ -63,6 +63,15 @@ stdenv.mkDerivation {
     })
   ];
 
+  postPatch = ''
+    # Remove the following substituteInPlace when updating
+    # to a release that contains change from PR
+    # https://github.com/facebookresearch/faiss/issues/3239
+    # that fixes building faiss with swig 4.2.x
+    substituteInPlace faiss/python/swigfaiss.swig \
+      --replace-fail '#ifdef SWIGWORDSIZE64' '#if (__SIZEOF_LONG__ == 8)'
+  '';
+
   buildInputs = [
     blas
     swig
