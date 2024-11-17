From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.torchvision: fix building on darwin
Date: Sun, 17 Nov 2024 20:24:54 +0000
Message-ID: <356798.patch.3d460547336f@nixpkgs.nixlore.dev>
In-Reply-To: <356798@nixpkgs.nixlore.dev>
References: <356798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356798/commits/3d460547336f267f5211885681500a87395dc264
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/278183972
https://hydra.nixos.org/build/278157714
(cherry picked from commit 9cdf6041631a8f2b35487870e8161b3c64c26801)
---
 .../python-modules/torchvision/default.nix    | 22 ++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/torchvision/default.nix b/pkgs/development/python-modules/torchvision/default.nix
index 7ec3e7858b56..2c81797f2e91 100644
--- a/pkgs/development/python-modules/torchvision/default.nix
+++ b/pkgs/development/python-modules/torchvision/default.nix
@@ -1,7 +1,10 @@
 {
   lib,
+  stdenv,
   torch,
+  apple-sdk_13,
   buildPythonPackage,
+  darwinMinVersionHook,
   fetchFromGitHub,
 
   # nativeBuildInputs
@@ -44,11 +47,20 @@ buildPythonPackage {
     which
   ] ++ lib.optionals cudaSupport [ cudaPackages.cuda_nvcc ];
 
-  buildInputs = [
-    libjpeg_turbo
-    libpng
-    torch.cxxdev
-  ];
+  buildInputs =
+    [
+      libjpeg_turbo
+      libpng
+      torch.cxxdev
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # This should match the SDK used by `torch` above
+      apple-sdk_13
+
+      # error: unknown type name 'MPSGraphCompilationDescriptor'; did you mean 'MPSGraphExecutionDescriptor'?
+      # https://developer.apple.com/documentation/metalperformanceshadersgraph/mpsgraphcompilationdescriptor/
+      (darwinMinVersionHook "12.0")
+    ];
 
   dependencies = [
     numpy
