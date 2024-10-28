From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torch: add MPS tester for darwin
Date: Mon, 28 Oct 2024 00:05:24 +0000
Message-ID: <351782.patch.d62d1a83c96f@nixpkgs.nixlore.dev>
In-Reply-To: <351782@nixpkgs.nixlore.dev>
References: <351782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351782/commits/d62d1a83c96f348a2dffd173e0824058924b644f
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 .../python-modules/torch/tests/default.nix    | 15 ++++++++++
 .../torch/tests/mk-mps-check.nix              | 29 +++++++++++++++++++
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/torch/tests/mk-mps-check.nix

diff --git a/pkgs/development/python-modules/torch/tests/default.nix b/pkgs/development/python-modules/torch/tests/default.nix
index 0ece3b7e31eb..e3a752e2778d 100644
--- a/pkgs/development/python-modules/torch/tests/default.nix
+++ b/pkgs/development/python-modules/torch/tests/default.nix
@@ -44,11 +44,26 @@ let
     feature = null;
     libraries = ps: [ ps.torch ];
   };
+
+  tester-mps = callPackage ./mk-mps-check.nix {
+    libraries = ps: [
+      # needed to suppress the warning "No module named 'numpy'" when running
+      # the test
+      ps.numpy
+
+      ps.torch
+    ];
+  };
 in
 {
   inherit tester-compileCpu;
   compileCpu = tester-compileCpu.gpuCheck;
 
+  # Runs the MPS check inside the build so CI exercises it; meta.platforms on
+  # the tester restricts it to darwin.
+  inherit tester-mps;
+  mps = tester-mps.gpuCheck;
+
   cpp-extension = callPackage ./cpp-extension.nix { };
 
   mnist-example = callPackage ./mnist-example { };
diff --git a/pkgs/development/python-modules/torch/tests/mk-mps-check.nix b/pkgs/development/python-modules/torch/tests/mk-mps-check.nix
new file mode 100644
index 000000000000..05904ee96793
--- /dev/null
+++ b/pkgs/development/python-modules/torch/tests/mk-mps-check.nix
@@ -0,0 +1,29 @@
+{
+  cudaPackages,
+  lib,
+  libraries,
+}:
+
+# writeGpuTestPython lives in cudaPackages, but with `feature = null` nothing
+# CUDA-specific is used: it only builds the tester script plus a `gpuCheck`
+# derivation that runs it, without any requiredSystemFeatures.
+cudaPackages.writeGpuTestPython
+  {
+    inherit libraries;
+    feature = null;
+    name = "mps";
+    meta.platforms = lib.platforms.darwin;
+    gpuCheckArgs.meta.platforms = lib.platforms.darwin;
+  }
+  ''
+    import torch
+
+    assert torch.backends.mps.is_built(), "MPS backend is not built"
+
+    if torch.backends.mps.is_available():
+        t = torch.randn(3, 3, device="mps")
+        result = t @ t.T
+        print(f"MPS computation result:\n{result}")
+    else:
+        print("MPS backend is built but no MPS device available")
+  ''
