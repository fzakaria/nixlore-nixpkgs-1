From: "Martin Schwaighofer" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/20] rocmPackages: skip building composable_kernel profiler for now
Date: Fri, 16 Feb 2024 02:06:02 +0000
Message-ID: <289187.patch.da8d70d53e56@nixpkgs.nixlore.dev>
In-Reply-To: <289187@nixpkgs.nixlore.dev>
References: <289187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289187/commits/da8d70d53e56304e60038cfad75feed808c250e3
X-GitHub-Login: ScatteredRay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We hit relocation R_X86_64_PC32 out of range errors for release builds that include all available targets.
See: https://github.com/ROCm/composable_kernel/issues/789
---
 .../rocm-modules/6/composable_kernel/default.nix            | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/rocm-modules/6/composable_kernel/default.nix b/pkgs/development/rocm-modules/6/composable_kernel/default.nix
index fef35d18b723..ac360482f4af 100644
--- a/pkgs/development/rocm-modules/6/composable_kernel/default.nix
+++ b/pkgs/development/rocm-modules/6/composable_kernel/default.nix
@@ -60,7 +60,11 @@ stdenv.mkDerivation (finalAttrs: {
   '' + lib.optionalString (!buildExamples) ''
     substituteInPlace CMakeLists.txt \
       --replace "add_subdirectory(example)" ""
-  '';
+  '' + ''
+    substituteInPlace CMakeLists.txt \
+      --replace "add_subdirectory(profiler)" ""
+  ''
+  ;
 
   postInstall = lib.optionalString buildTests ''
     mkdir -p $test/bin
