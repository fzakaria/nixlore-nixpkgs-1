From: "Leonardo Romor" <leonardo.romor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.nsight_compute: fix
Date: Wed, 02 Jul 2025 09:10:56 +0000
Message-ID: <421728.patch.5fc06607e3f9@nixpkgs.nixlore.dev>
In-Reply-To: <421728@nixpkgs.nixlore.dev>
References: <421728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421728/commits/5fc06607e3f94c5e8877f2b35622d16585c5a59c
X-GitHub-Login: lromor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Binaries ncu,ncu-ui could not find required target platform directory 'bin/target/linux-desktop...' leading to missing profiler metadata. Changed the final derivation directory structure to accomodate that.
---
 .../cuda-modules/_cuda/fixups/nsight_compute.nix   | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/cuda-modules/_cuda/fixups/nsight_compute.nix b/pkgs/development/cuda-modules/_cuda/fixups/nsight_compute.nix
index babb54fdd0c7..cc7f5e1abef8 100644
--- a/pkgs/development/cuda-modules/_cuda/fixups/nsight_compute.nix
+++ b/pkgs/development/cuda-modules/_cuda/fixups/nsight_compute.nix
@@ -40,17 +40,19 @@ in
   postInstall =
     prevAttrs.postInstall or ""
     + ''
-      moveToOutput 'ncu' "''${!outputBin}/bin"
-      moveToOutput 'ncu-ui' "''${!outputBin}/bin"
-      moveToOutput 'host/${archDir}' "''${!outputBin}/bin"
-      moveToOutput 'target/${archDir}' "''${!outputBin}/bin"
-      wrapQtApp "''${!outputBin}/bin/host/${archDir}/ncu-ui.bin"
+      mkdir -p "$out/bin"
+      moveToOutput 'host/${archDir}' "$out"
+      moveToOutput 'target/${archDir}' "$out"
+      wrapQtApp "$out/host/${archDir}/ncu-ui.bin"
+      ln -snf "$out/target/linux-desktop-glibc_2_11_3-x64/ncu" "$out/bin/"
+      ln -snf "$out/host/linux-desktop-glibc_2_11_3-x64/ncu-ui" "$out/bin/"
+      rm "$out/ncu" "$out/ncu-ui"
     '';
   preFixup =
     prevAttrs.preFixup or ""
     + ''
       # lib needs libtiff.so.5, but nixpkgs provides libtiff.so.6
-      patchelf --replace-needed libtiff.so.5 libtiff.so "''${!outputBin}/bin/host/${archDir}/Plugins/imageformats/libqtiff.so"
+      patchelf --replace-needed libtiff.so.5 libtiff.so "$out/host/${archDir}/Plugins/imageformats/libqtiff.so"
     '';
   autoPatchelfIgnoreMissingDeps = prevAttrs.autoPatchelfIgnoreMissingDeps or [ ] ++ [
     "libnvidia-ml.so.1"
