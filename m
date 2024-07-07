From: "Alexis Praga" <alexis.praga@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.tensorflow: remove distutils
Date: Sun, 07 Jul 2024 10:07:34 +0000
Message-ID: <325224.patch.21ce0d2d77a9@nixpkgs.nixlore.dev>
In-Reply-To: <325224@nixpkgs.nixlore.dev>
References: <325224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325224/commits/21ce0d2d77a91d757103b691b51c5e932bfede47
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove distutils reference using an archlinux patches.
Fixes #305827 while waiting for upstream fix.
---
 pkgs/development/python-modules/tensorflow/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
index 5f41420dffbc..e3c98337830a 100644
--- a/pkgs/development/python-modules/tensorflow/default.nix
+++ b/pkgs/development/python-modules/tensorflow/default.nix
@@ -233,6 +233,13 @@ let
         url = "https://github.com/bazelbuild/rules_cc/commit/156497dc89100db8a3f57b23c63724759d431d05.diff";
         hash = "sha256-NES1KeQmMiUJQVoV6dS4YGRxxkZEjOpFSCyOq9HZYO0=";
       })
+
+      # https://github.com/tensorflow/tensorflow/issues/58073
+      (fetchpatch {
+        name = "tensorflow-python3.12-no-distutil";
+        url = "https://gitlab.archlinux.org/archlinux/packaging/packages/tensorflow/-/raw/fff04b07ca2bc6758f81505cc396c91f7466c08a/tensorflow-2.16.1-python-distutils-removal.patch";
+        hash = "sha256-t+vP8pwCn3D8W2s33QiPm8SjgKVjIxD6cg4kESh1dL4=";
+      })
     ];
     postPatch = "popd";
 
@@ -612,7 +619,6 @@ let
 in
 buildPythonPackage {
   inherit version pname;
-  disabled = pythonAtLeast "3.12";
 
   src = bazel-build.python;
 
