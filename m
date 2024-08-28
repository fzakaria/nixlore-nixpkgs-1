From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python312Packages.pyopencl: properly sort inputs
Date: Wed, 28 Aug 2024 12:29:11 +0000
Message-ID: <337923.patch.436a898d290c@nixpkgs.nixlore.dev>
In-Reply-To: <337923@nixpkgs.nixlore.dev>
References: <337923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337923/commits/436a898d290c87bf1e446c2458131d95291a5a85
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyopencl/default.nix            | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pyopencl/default.nix b/pkgs/development/python-modules/pyopencl/default.nix
index 2fb73da4a95f..62afa4959d7b 100644
--- a/pkgs/development/python-modules/pyopencl/default.nix
+++ b/pkgs/development/python-modules/pyopencl/default.nix
@@ -6,17 +6,19 @@
 
   # build-system
   cmake,
-  scikit-build-core,
-  ninja,
   nanobind,
+  ninja,
+  numpy,
+  scikit-build-core,
 
-  # dependencies
+  # buildInputs
+  opencl-headers,
+  pybind11,
   darwin,
-  numpy,
   ocl-icd,
-  opencl-headers,
+
+  # dependencies
   platformdirs,
-  pybind11,
   pytools,
 
   # tests
