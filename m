From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/71] opencv4: add cudaPackages to passthru for dependents to use
Date: Tue, 23 Apr 2024 03:54:36 +0000
Message-ID: <306172.patch.69920b6e63e1@nixpkgs.nixlore.dev>
In-Reply-To: <306172@nixpkgs.nixlore.dev>
References: <306172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306172/commits/69920b6e63e1038a8569ecd41a34aeccfc8cb65d
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/opencv/4.x.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
index 136a492ec178..793659fc32ad 100644
--- a/pkgs/development/libraries/opencv/4.x.nix
+++ b/pkgs/development/libraries/opencv/4.x.nix
@@ -531,6 +531,8 @@ effectiveStdenv.mkDerivation {
 
   passthru = {
     cudaSupport = enableCuda;
+    # OpenCV's OpenCVConfig.cmake requires consumers to use the same version of CUDA.
+    inherit cudaPackages;
 
     tests = {
       inherit (gst_all_1) gst-plugins-bad;
