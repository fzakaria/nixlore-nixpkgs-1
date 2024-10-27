From: "Graham Bennett" <graham@grahambennett.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fixup! [wip] triton-bin: fix build
Date: Sun, 27 Oct 2024 11:23:52 +0000
Message-ID: <351627.patch.573fad09bf81@nixpkgs.nixlore.dev>
In-Reply-To: <351627@nixpkgs.nixlore.dev>
References: <351627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351627/commits/573fad09bf8156edb867ed60ebfd86e15f51a8a2
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/triton/bin.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/triton/bin.nix b/pkgs/development/python-modules/triton/bin.nix
index b6c3fca66fdd..c9a88c7f8769 100644
--- a/pkgs/development/python-modules/triton/bin.nix
+++ b/pkgs/development/python-modules/triton/bin.nix
@@ -52,6 +52,10 @@ buildPythonPackage rec {
   postFixup =
     ''
       chmod +x "$out/${python.sitePackages}/triton/backends/nvidia/bin/ptxas"
+      substituteInPlace $out/${python.sitePackages}/triton/backends/nvidia/driver.py \
+        --replace \
+          'return [libdevice_dir, *libcuda_dirs()]' \
+          'return [libdevice_dir, "${addDriverRunpath.driverLink}/lib", "${cudaPackages.cuda_cudart}/lib/stubs/"]'
     '';
 
   meta = with lib; {
