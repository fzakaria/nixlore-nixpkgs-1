From: "Graham Bennett" <graham@grahambennett.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fixup! [wip] triton-bin: fix build
Date: Sun, 27 Oct 2024 11:23:53 +0000
Message-ID: <351627.patch.585685ed261f@nixpkgs.nixlore.dev>
In-Reply-To: <351627@nixpkgs.nixlore.dev>
References: <351627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351627/commits/585685ed261f33676bc296228e85465c2668cef9
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/triton/bin.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/triton/bin.nix b/pkgs/development/python-modules/triton/bin.nix
index c9a88c7f8769..d3f646fdbe05 100644
--- a/pkgs/development/python-modules/triton/bin.nix
+++ b/pkgs/development/python-modules/triton/bin.nix
@@ -49,14 +49,13 @@ buildPythonPackage rec {
   dontStrip = true;
 
   # If this breaks, consider replacing with "${cuda_nvcc}/bin/ptxas"
-  postFixup =
-    ''
-      chmod +x "$out/${python.sitePackages}/triton/backends/nvidia/bin/ptxas"
-      substituteInPlace $out/${python.sitePackages}/triton/backends/nvidia/driver.py \
-        --replace \
-          'return [libdevice_dir, *libcuda_dirs()]' \
-          'return [libdevice_dir, "${addDriverRunpath.driverLink}/lib", "${cudaPackages.cuda_cudart}/lib/stubs/"]'
-    '';
+  postFixup = ''
+    chmod +x "$out/${python.sitePackages}/triton/backends/nvidia/bin/ptxas"
+    substituteInPlace $out/${python.sitePackages}/triton/backends/nvidia/driver.py \
+      --replace \
+        'return [libdevice_dir, *libcuda_dirs()]' \
+        'return [libdevice_dir, "${addDriverRunpath.driverLink}/lib", "${cudaPackages.cuda_cudart}/lib/stubs/"]'
+  '';
 
   meta = with lib; {
     description = "Language and compiler for custom Deep Learning operations";
