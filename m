From: "Phil Dyer" <phildyer@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rPackages: compile r-torch from source
Date: Thu, 26 Sep 2024 07:07:52 +0000
Message-ID: <344593.patch.bad68ba7a599@nixpkgs.nixlore.dev>
In-Reply-To: <344593@nixpkgs.nixlore.dev>
References: <344593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344593/commits/bad68ba7a5997bab1064f78629f175b6cb0c2327
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issues:

- Nixpkgs doesn't have pytorch 2.0.1
- liblantern fails to compile
---
 pkgs/development/r-modules/default.nix | 41 ++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 3ac1f52f2e76..c05411a33a4a 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -596,6 +596,10 @@ let
     symbolicQspray = [ pkgs.pkg-config ];
     sphereTessellation = [ pkgs.pkg-config ];
     vapour = [ pkgs.pkg-config ];
+    torch = with pkgs; [
+      cmake
+      gcc11
+    ];
   };
 
   packagesWithBuildInputs = {
@@ -803,6 +807,19 @@ let
     MedianaDesigner = [ pkgs.zlib.dev ];
     ChemmineOB = [ pkgs.eigen ];
     DGP4LCF = [ pkgs.lapack pkgs.blas ];
+    #Wrap with mkIf cuda=true or similar
+    torch = [
+      pkgs.cudaPackages_11_8.cuda_cudart.dev
+      pkgs.cudaPackages_11_8.cuda_nvrtc.dev
+      pkgs.cudaPackages_11_8.cuda_nvrtc.lib
+      pkgs.cudaPackages_11_8.cuda_nvtx.dev
+      pkgs.cudaPackages_11_8.cuda_nvcc # no lib or dev?
+      pkgs.cudaPackages_11_8.libcusparse.dev
+      pkgs.cudaPackages_11_8.libcusolver.dev
+      pkgs.cudaPackages_11_8.libcublas.dev
+      pkgs.cudaPackages_11_8.cudnn.dev
+      # pkgs.python3Packages.torchWithCuda.dev # pulled in by setting env var TORCH_PATH in torch override
+    ];
   };
 
   packagesRequiringX = [
@@ -1825,8 +1842,31 @@ let
     });
 
     torch = old.torch.overrideAttrs (attrs: {
+      # CRAN source is modified, and does not contain lantern source
+      src = pkgs.fetchFromGitHub {
+        owner = "mlverse";
+        repo = "torch";
+        rev = "v${lib.strings.removePrefix "r-torch-" attrs.name}";
+        sha256 ="sha256-AqigcWB3mZUsC9sQ7WKqPd7sTAMEHE7mqbjEmuztxfs=";
+      };
+      env = {
+        BUILD_LANTERN = "1";
+        CUDA = "11.8";
+        # May need libtorch 2.0.1
+        # Trialled libtorch-bin, missing a header file
+        TORCH_PATH = "${pkgs.python3Packages.torchWithCuda.dev}";
+      };
+#      cmakeFlags = [
+#        "-DCMAKE_C_COMPILER=${pkgs.gcc11}/bin/cc"
+#        "-DCMAKE_CXX_COMPILER=${pkgs.gcc11}/bin/c++"
+#      ];
       preConfigure = ''
         patchShebangs configure
+        substituteInPlace configure \
+             --replace-fail "\$R_PACKAGE_DIR" "$out"
+        # I think this might be a bug
+        substituteInPlace src/lantern/CMakeLists.txt \
+             --replace-fail '"ENV{TORCH_PATH}"' '"$ENV{TORCH_PATH}"'
       '';
     });
 
@@ -1845,5 +1885,6 @@ let
       '';
     });
   };
+
 in
   self
