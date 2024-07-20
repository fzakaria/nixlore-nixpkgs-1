From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python311Packages.torch.tests.tester-*Available: unbreak for non-default python package sets
Date: Sat, 20 Jul 2024 13:20:12 +0000
Message-ID: <328661.patch.3b76c33407a6@nixpkgs.nixlore.dev>
In-Reply-To: <328661@nixpkgs.nixlore.dev>
References: <328661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328661/commits/3b76c33407a6b09d78b70717f43a2b32eda35902
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/torch/mk-runtime-check.nix          |  7 ++++---
 pkgs/development/python-modules/torch/tests.nix        | 10 +++-------
 2 files changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/torch/mk-runtime-check.nix b/pkgs/development/python-modules/torch/mk-runtime-check.nix
index 14560b06f87c..61180a19aaba 100644
--- a/pkgs/development/python-modules/torch/mk-runtime-check.nix
+++ b/pkgs/development/python-modules/torch/mk-runtime-check.nix
@@ -1,14 +1,15 @@
 {
   cudaPackages,
   feature,
-  torch,
+  libraries,
   versionAttr,
+  pythonPackages,
 }:
 
-cudaPackages.writeGpuTestPython
+(cudaPackages.writeGpuTestPython.override { python3Packages = pythonPackages; })
   {
     inherit feature;
-    libraries = [ torch ];
+    inherit libraries;
     name = "${feature}Available";
   }
   ''
diff --git a/pkgs/development/python-modules/torch/tests.nix b/pkgs/development/python-modules/torch/tests.nix
index 76b901cbcea9..92ddccccbaeb 100644
--- a/pkgs/development/python-modules/torch/tests.nix
+++ b/pkgs/development/python-modules/torch/tests.nix
@@ -1,8 +1,4 @@
-{
-  callPackage,
-  torchWithCuda,
-  torchWithRocm,
-}:
+{ callPackage }:
 
 {
   # To perform the runtime check use either
@@ -11,11 +7,11 @@
   tester-cudaAvailable = callPackage ./mk-runtime-check.nix {
     feature = "cuda";
     versionAttr = "cuda";
-    torch = torchWithCuda;
+    libraries = ps: [ ps.torchWithCuda ];
   };
   tester-rocmAvailable = callPackage ./mk-runtime-check.nix {
     feature = "rocm";
     versionAttr = "hip";
-    torch = torchWithRocm;
+    libraries = ps: [ ps.torchWithRocm ];
   };
 }
