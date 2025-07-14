From: "Sean Gilligan" <sean@msgilligan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] graalvm-oracle_24: nix fmt
Date: Mon, 14 Jul 2025 06:48:13 +0000
Message-ID: <425010.patch.4b09641854c0@nixpkgs.nixlore.dev>
In-Reply-To: <425010@nixpkgs.nixlore.dev>
References: <425010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425010/commits/4b09641854c0b8afd83ba9d2dd42417eb4dd85c6
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix Nix formatting issue that is failing GitHub Actions checks.
This should be squashed into PR #423224
---
 .../graalvm/graalvm-oracle/default.nix        | 34 ++++++++++++-------
 1 file changed, 21 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/compilers/graalvm/graalvm-oracle/default.nix b/pkgs/development/compilers/graalvm/graalvm-oracle/default.nix
index 5245822bd79f..bd40f17b151a 100644
--- a/pkgs/development/compilers/graalvm/graalvm-oracle/default.nix
+++ b/pkgs/development/compilers/graalvm/graalvm-oracle/default.nix
@@ -8,16 +8,24 @@
   version ? "24",
 }:
 
-let graal = (graalvmPackages.buildGraalvm {
-  inherit useMusl version;
-  src = fetchurl (import ./hashes.nix).${version}.${stdenv.system};
-  meta.platforms = builtins.attrNames (import ./hashes.nix).${version};
-  meta.license = lib.licenses.unfree;
-  pname = "graalvm-oracle";
-}).overrideAttrs (prev: {
-  propagatedBuildInputs = (prev.propagatedBuildInputs or []) ++ [ onnxruntime ];
-  postFixup = (prev.postFixup or "") + ''
-    patchelf --replace-needed libonnxruntime.so.1.18.0 libonnxruntime.so.1 $out/lib/svm/profile_inference/onnx/native/libonnxruntime4j_jni.so
-  '';
-});
-in graal.overrideAttrs (prev: { passthru.home = graal; })
+let
+  graal =
+    (graalvmPackages.buildGraalvm {
+      inherit useMusl version;
+      src = fetchurl (import ./hashes.nix).${version}.${stdenv.system};
+      meta.platforms = builtins.attrNames (import ./hashes.nix).${version};
+      meta.license = lib.licenses.unfree;
+      pname = "graalvm-oracle";
+    }).overrideAttrs
+      (prev: {
+        propagatedBuildInputs = (prev.propagatedBuildInputs or [ ]) ++ [ onnxruntime ];
+        postFixup =
+          (prev.postFixup or "")
+          + ''
+            patchelf --replace-needed libonnxruntime.so.1.18.0 libonnxruntime.so.1 $out/lib/svm/profile_inference/onnx/native/libonnxruntime4j_jni.so
+          '';
+      });
+in
+graal.overrideAttrs (prev: {
+  passthru.home = graal;
+})
