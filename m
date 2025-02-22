From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa: remove references to opencl output in drivers output
Date: Sat, 22 Feb 2025 01:42:32 +0000
Message-ID: <384106.patch.b48538d24756@nixpkgs.nixlore.dev>
In-Reply-To: <384106@nixpkgs.nixlore.dev>
References: <384106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384106/commits/b48538d247567fcebac6599b222ee49b0707d1b0
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ nix why-depends --all --precise --file . mesa.drivers mesa.opencl
/nix/store/pzr5nvrk6l9f635inynvh66wmzj0zz4p-mesa-24.3.4-drivers
└───lib/libEGL_mesa.so.0.0.0: …se nearest filtering./nix/store/mwy556rx53hwpspb9lg9ydjgx5iphqz3-mesa-24.3.4-opencl/lib/gallium-…
    lib/libGLX_mesa.so.0.0.0: …se nearest filtering./nix/store/mwy556rx53hwpspb9lg9ydjgx5iphqz3-mesa-24.3.4-opencl/lib/gallium-…
    → /nix/store/mwy556rx53hwpspb9lg9ydjgx5iphqz3-mesa-24.3.4-opencl
```

A solid GB is shaved off the runtime closure

```console
$ nvd diff /nix/store/pzr5nvrk6l9f635inynvh66wmzj0zz4p-mesa-24.3.4-drivers/ /nix/store/5sh0xzw5f957b30q1p36wi5685710ky6-mesa-24.3.4-drivers/
<<< /nix/store/pzr5nvrk6l9f635inynvh66wmzj0zz4p-mesa-24.3.4-drivers
>>> /nix/store/5sh0xzw5f957b30q1p36wi5685710ky6-mesa-24.3.4-drivers
Version changes:
[C*]  #1  mesa  24.3.4, 24.3.4-drivers, 24.3.4-opencl -> 24.3.4, 24.3.4-drivers
Removed packages:
[R.]  #1  SPIRV-LLVM-Translator  19.1.0
[R.]  #2  clang                  19.1.7-lib
[R.]  #3  libclc                 19.1.7, 19.1.7-dev
Closure size: 59 -> 54 (2 paths added, 7 paths removed, delta -5, disk usage -959.9MiB).
```
---
 pkgs/development/libraries/mesa/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index 633770b6862c..ac1a4a637e93 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -308,6 +308,7 @@ in stdenv.mkDerivation {
 
   postInstall = ''
     # Move driver-related bits to $drivers
+    moveToOutput "lib/gallium-pipe" $drivers
     moveToOutput "lib/gbm" $drivers
     moveToOutput "lib/lib*_mesa*" $drivers
     moveToOutput "lib/libgallium*" $drivers
@@ -339,7 +340,6 @@ in stdenv.mkDerivation {
 
     moveToOutput bin/intel_clc $driversdev
     moveToOutput bin/mesa_clc $driversdev
-    moveToOutput lib/gallium-pipe $opencl
     moveToOutput "lib/lib*OpenCL*" $opencl
     moveToOutput "lib/libOSMesa*" $osmesa
     moveToOutput bin/spirv2dxil $spirv2dxil
@@ -392,7 +392,7 @@ in stdenv.mkDerivation {
 
   env.NIX_CFLAGS_COMPILE = toString ([
     "-UPIPE_SEARCH_DIR"
-    "-DPIPE_SEARCH_DIR=\"${placeholder "opencl"}/lib/gallium-pipe\""
+    "-DPIPE_SEARCH_DIR=\"${placeholder "drivers"}/lib/gallium-pipe\""
   ]);
 
   passthru = {
