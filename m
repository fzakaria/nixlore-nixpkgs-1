From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] librealsense: unbreak cuda
Date: Sun, 18 Aug 2024 00:05:07 +0000
Message-ID: <335488.patch.98a6160ab979@nixpkgs.nixlore.dev>
In-Reply-To: <335488@nixpkgs.nixlore.dev>
References: <335488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335488/commits/98a6160ab97959600ef689176eea572f348c54c1
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/librealsense/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/librealsense/default.nix b/pkgs/development/libraries/librealsense/default.nix
index 4f0532de4ed6..0e0bfc51cb42 100644
--- a/pkgs/development/libraries/librealsense/default.nix
+++ b/pkgs/development/libraries/librealsense/default.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
     libusb1
     gcc.cc.lib
     nlohmann_json
-  ] ++ lib.optional cudaSupport cudaPackages.cudatoolkit
+  ] ++ lib.optionals cudaSupport [ cudaPackages.cuda_cudart ]
     ++ lib.optionals enablePython (with pythonPackages; [ python pybind11 ])
     ++ lib.optionals enableGUI [ mesa gtk3 glfw libGLU curl ];
 
@@ -59,6 +59,8 @@ stdenv.mkDerivation rec {
     cmake
     ninja
     pkg-config
+  ] ++ lib.optionals cudaSupport [
+    cudaPackages.cuda_nvcc
   ];
 
   cmakeFlags = [
