From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 65/71] firestarter: use nixpkgs-provided hwloc
Date: Tue, 23 Apr 2024 03:55:17 +0000
Message-ID: <306172.patch.560dd49b4841@nixpkgs.nixlore.dev>
In-Reply-To: <306172@nixpkgs.nixlore.dev>
References: <306172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306172/commits/560dd49b484143db97ea94dc75f55287be80498d
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/misc/firestarter/default.nix | 39 ++-----------------
 1 file changed, 3 insertions(+), 36 deletions(-)

diff --git a/pkgs/applications/misc/firestarter/default.nix b/pkgs/applications/misc/firestarter/default.nix
index c4d1c40a7dc1..43913f995d65 100644
--- a/pkgs/applications/misc/firestarter/default.nix
+++ b/pkgs/applications/misc/firestarter/default.nix
@@ -2,13 +2,13 @@
 , stdenv
 , lib
 , fetchFromGitHub
-, fetchzip
 , autoAddDriverRunpath
 , cmake
 , glibc_multi
 , glibc
 , git
 , pkg-config
+, pkgs
 , cudaPackages ? {}
 , withCuda ? config.cudaSupport
 }:
@@ -16,43 +16,10 @@
 let
   inherit (lib.lists) optionals;
   inherit (lib.strings) cmakeBool cmakeFeature optionalString;
-  inherit (lib.versions) majorMinor;
   inherit (cudaPackages) cuda_cudart cuda_nvcc cudaOlder libcublas libcurand;
-
-  hwloc = stdenv.mkDerivation (finalAttrs: {
-    pname = "hwloc";
-    version = "2.2.0";
-
-    src = fetchzip {
-      url = "https://download.open-mpi.org/release/hwloc/v${majorMinor finalAttrs.version}/hwloc-${finalAttrs.version}.tar.gz";
-      sha256 = "1ibw14h9ppg8z3mmkwys8vp699n85kymdz20smjd2iq9b67y80b6";
-    };
-
-    configureFlags = [
-      "--enable-static"
-      "--disable-libudev"
-      "--disable-shared"
-      "--disable-doxygen"
-      "--disable-libxml2"
-      "--disable-cairo"
-      "--disable-io"
-      "--disable-pci"
-      "--disable-opencl"
-      "--disable-cuda"
-      "--disable-nvml"
-      "--disable-gl"
-      "--disable-libudev"
-      "--disable-plugin-dlopen"
-      "--disable-plugin-ltdl"
-    ];
-
-    nativeBuildInputs = [ pkg-config ];
-
-    enableParallelBuilding = true;
-
-    outputs = [ "out" "lib" "dev" "doc" "man" ];
+  hwloc = pkgs.hwloc.overrideAttrs (prevAttrs: {
+    configureFlags = prevAttrs.configureFlags ++ [ "--enable-static" ];
   });
-
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "firestarter";
