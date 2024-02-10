From: "Martin Schwaighofer" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/33] rocmPackages: skip building composable_kernel profiler for now
Date: Sat, 10 Feb 2024 19:14:05 +0000
Message-ID: <287846.patch.edd570c5961f@nixpkgs.nixlore.dev>
In-Reply-To: <287846@nixpkgs.nixlore.dev>
References: <287846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287846/commits/edd570c5961f310bd87e1b43e45be8e56583aee0
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We hit relocation R_X86_64_PC32 out of range errors for release builds that include all available targets.
See: https://github.com/ROCm/composable_kernel/issues/789
---
 .../rocm-modules/6/composable_kernel/default.nix            | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/rocm-modules/6/composable_kernel/default.nix b/pkgs/development/rocm-modules/6/composable_kernel/default.nix
index 37c32ac2cecd..265a234baed5 100644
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
