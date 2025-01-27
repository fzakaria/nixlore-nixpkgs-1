From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cmake: set CMAKE_BUILD_PARALLEL_LEVEL
Date: Mon, 27 Jan 2025 02:20:55 +0000
Message-ID: <377192.patch.faaacb5ce2c8@nixpkgs.nixlore.dev>
In-Reply-To: <377192@nixpkgs.nixlore.dev>
References: <377192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377192/commits/faaacb5ce2c82e80a1a1b5f58267512e90d0577f
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://cmake.org/cmake/help/latest/envvar/CMAKE_BUILD_PARALLEL_LEVEL.html
---
 pkgs/by-name/cm/cmake/setup-hook.sh | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh
index 3df8b9bd986b..a6f5a4f57a5b 100755
--- a/pkgs/by-name/cm/cmake/setup-hook.sh
+++ b/pkgs/by-name/cm/cmake/setup-hook.sh
@@ -131,6 +131,9 @@ cmakeConfigurePhase() {
         enableParallelBuilding=1
         echo "cmake: enabled parallel building"
     fi
+    if [[ "$enableParallelBuilding" -ne 0 ]]; then
+        export CMAKE_BUILD_PARALLEL_LEVEL=$NIX_BUILD_CORES
+    fi
 
     if ! [[ -v enableParallelInstalling ]]; then
         enableParallelInstalling=1
