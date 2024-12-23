From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] magic-wormhole: fix test for twisted 24.10.0
Date: Mon, 23 Dec 2024 15:27:35 +0000
Message-ID: <367669.patch.dd15820cc1de@nixpkgs.nixlore.dev>
In-Reply-To: <367669@nixpkgs.nixlore.dev>
References: <367669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367669/commits/dd15820cc1de15a9dfa7d8264c43a3b551e63108
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/magic-wormhole/default.nix          | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/magic-wormhole/default.nix b/pkgs/development/python-modules/magic-wormhole/default.nix
index d48fce2d2d97..0f01a6d2fd9a 100644
--- a/pkgs/development/python-modules/magic-wormhole/default.nix
+++ b/pkgs/development/python-modules/magic-wormhole/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
 
   # build-system
   setuptools,
@@ -45,6 +46,15 @@ buildPythonPackage rec {
     hash = "sha256-BxPF4iQ91wLBagdvQ/Y89VIZBkMxFiEHnK+BU55Bwr4=";
   };
 
+  patches = [
+    # TODO: drop patch for magic-wormhole > 0.17.0
+    # fix test for twisted 24.10.0 (https://github.com/magic-wormhole/magic-wormhole/pull/554)
+    (fetchpatch {
+      name = "fix-twisted-24.10.0.patch";
+      url = "https://github.com/magic-wormhole/magic-wormhole/commit/d7353cad6fe9d43620a0de33a634f395757d2e5c.patch";
+      hash = "sha256-mvgVFW3Fa2I8/39ron0bYYsJNm2r97jnLFCfhtHSIP0=";
+    })
+  ];
   postPatch =
     # enable tests by fixing the location of the wormhole binary
     ''
