From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] Revert "opencv: export CUDA_TOOLKIT_ROOT_DIR so findCUDA uses Nix-selected toolkit"
Date: Tue, 24 Jun 2025 23:34:23 +0000
Message-ID: <419716.patch.8b38ae246601@nixpkgs.nixlore.dev>
In-Reply-To: <419716@nixpkgs.nixlore.dev>
References: <419716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419716/commits/8b38ae2466016293517461e1fc5a4d78a7943a00
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 9bb1700d790325f5a8608e3287b51bd5bdb56e90.

Packages should use `opencv.cxxdev` to bring in OpenCV's C++ dev files.
---
 pkgs/development/libraries/opencv/4.x.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
index fc2432d6bc94..dd62e5398981 100644
--- a/pkgs/development/libraries/opencv/4.x.nix
+++ b/pkgs/development/libraries/opencv/4.x.nix
@@ -585,13 +585,9 @@ effectiveStdenv.mkDerivation {
       mkdir -p "$cxxdev/nix-support"
       echo "''${!outputDev}" >> "$cxxdev/nix-support/propagated-build-inputs"
     ''
-    # hard-wire CUDA_TOOLKIT_ROOT_DIR so FindCUDA sees the toolkit
     # remove the requirement that the exact same version of CUDA is used in packages
-    #   consuming OpenCV's CMakes files
+    # consuming OpenCV's CMakes files
     + optionalString enableCuda ''
-      sed -i '1s;^;set(CUDA_TOOLKIT_ROOT_DIR ${cudaPackages.cudatoolkit})\n;' \
-        "$out/lib/cmake/opencv4/OpenCVConfig.cmake"
-
       substituteInPlace "$out/lib/cmake/opencv4/OpenCVConfig.cmake" \
         --replace-fail \
           'find_host_package(CUDA ''${OpenCV_CUDA_VERSION} EXACT REQUIRED)' \
