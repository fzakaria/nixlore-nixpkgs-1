From: "fleaz" <mail@felixbreidenstein.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/doc/manual: Update opengl section for Intel
Date: Thu, 30 Jan 2025 18:06:47 +0000
Message-ID: <378076.patch.39aa00d470c2@nixpkgs.nixlore.dev>
In-Reply-To: <378076@nixpkgs.nixlore.dev>
References: <378076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378076/commits/39aa00d470c263da44b30f3766f7ecdd2257bcb4
X-GitHub-Login: fleaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Intel removed support for <12th Gen from the intel-compute-runtime
package, so people with older CPUs will need to install the legacy
package.
---
 nixos/doc/manual/configuration/gpu-accel.chapter.md | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/nixos/doc/manual/configuration/gpu-accel.chapter.md b/nixos/doc/manual/configuration/gpu-accel.chapter.md
index 8afa2807b7b6..39c5abffb5c2 100644
--- a/nixos/doc/manual/configuration/gpu-accel.chapter.md
+++ b/nixos/doc/manual/configuration/gpu-accel.chapter.md
@@ -64,15 +64,14 @@ enables OpenCL support:
 
 ### Intel {#sec-gpu-accel-opencl-intel}
 
-[Intel Gen8 and later
-GPUs](https://en.wikipedia.org/wiki/List_of_Intel_graphics_processing_units#Gen8)
-are supported by the Intel NEO OpenCL runtime that is provided by the
-intel-compute-runtime package. The proprietary Intel OpenCL runtime, in
-the intel-ocl package, is an alternative for Gen7 GPUs.
+[Intel Gen12 and later GPUs](https://en.wikipedia.org/wiki/List_of_Intel_graphics_processing_units#Gen12)
+are supported by the Intel NEO OpenCL runtime that is provided by the `intel-compute-runtime` package.
+The previous generations (8,9 and 11), have been moved to the `intel-compute-runtime-legacy1` package.
+The proprietary Intel OpenCL runtime, in the `intel-ocl` package, is an alternative for Gen7 GPUs.
 
-The intel-compute-runtime or intel-ocl package can be added to
+Both `intel-compute-runtime` packages, as well as the `intel-ocl` package can be added to
 [](#opt-hardware.graphics.extraPackages)
-to enable OpenCL support. For example, for Gen8 and later GPUs, the following
+to enable OpenCL support. For example, for Gen12 and later GPUs, the following
 configuration can be used:
 
 ```nix
