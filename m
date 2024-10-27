From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] librealsenseWithCuda: add passthru.test.hasCudaObjects
Date: Sun, 27 Oct 2024 15:02:34 +0000
Message-ID: <351679.patch.727365a12985@nixpkgs.nixlore.dev>
In-Reply-To: <351679@nixpkgs.nixlore.dev>
References: <351679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351679/commits/727365a1298598f146480aeb2a3f2eb83a691042
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/librealsense/default.nix        | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/librealsense/default.nix b/pkgs/development/libraries/librealsense/default.nix
index ef311bdd0246..cc780eaef3f6 100644
--- a/pkgs/development/libraries/librealsense/default.nix
+++ b/pkgs/development/libraries/librealsense/default.nix
@@ -21,16 +21,19 @@
 assert cudaSupport -> (cudaPackages?cudatoolkit && cudaPackages.cudatoolkit != null);
 assert enablePython -> pythonPackages != null;
 
-stdenv.mkDerivation rec {
-  pname = "librealsense";
+stdenv.mkDerivation (finalAttrs: {
+  pname = "librealsense"
+  + lib.optionalString enablePython "-py${pythonPackages.python.version}"
+  + lib.optionalString cudaSupport "-cu${cudaPackages.cudatoolkit.version}"
+  + lib.optionalString enableGUI "-gui";
   version = "2.56.2";
 
   outputs = [ "out" "dev" ];
 
   src = fetchFromGitHub {
     owner = "IntelRealSense";
-    repo = pname;
-    rev = "v${version}";
+    repo = "librealsense";
+    rev = "v${finalAttrs.version}";
     sha256 = "sha256-7DO+AC9R6mnSs52ex/uIzEv7q+fS7FQ5FGYe5niap4Q=";
   };
 
@@ -84,6 +87,12 @@ stdenv.mkDerivation rec {
     cp ../wrappers/python/pyrealsense2/__init__.py $out/${pythonPackages.python.sitePackages}/pyrealsense2
   '';
 
+  passthru.tests = lib.optionalAttrs cudaSupport {
+    hasCudaObjects = cudaPackages.hasCudaObjects {
+      package = finalAttrs.finalPackage;
+    };
+  };
+
   meta = with lib; {
     description = "Cross-platform library for Intel® RealSense™ depth cameras (D400 series and the SR300)";
     homepage = "https://github.com/IntelRealSense/librealsense";
@@ -91,4 +100,4 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ brian-dawn pbsds ];
     platforms = platforms.unix;
   };
-}
+})
