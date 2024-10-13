From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hdf4: fix cross
Date: Sun, 13 Oct 2024 18:24:42 +0000
Message-ID: <348319.patch.815fd2acbde8@nixpkgs.nixlore.dev>
In-Reply-To: <348319@nixpkgs.nixlore.dev>
References: <348319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348319/commits/815fd2acbde8a1f75b4d58a3d4d6174a049a90d0
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/hdf4/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/hdf4/default.nix b/pkgs/tools/misc/hdf4/default.nix
index 6553c1c70d65..9a86490ddcfe 100644
--- a/pkgs/tools/misc/hdf4/default.nix
+++ b/pkgs/tools/misc/hdf4/default.nix
@@ -93,7 +93,11 @@ stdenv.mkDerivation rec {
     "-DCMAKE_Fortran_FLAGS=-fallow-argument-mismatch"
   ]
   else [ "-DHDF4_BUILD_FORTRAN=OFF" ]
-  );
+  ) ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
+    "-DTEST_LFS_WORKS_RUN=OFF"
+    "-DH4_PRINTF_LL_TEST_RUN=OFF"
+    "-DH4_PRINTF_LL_TEST_RUN__TRYRUN_OUTPUT="
+  ];
 
   env = lib.optionalAttrs stdenv.cc.isClang {
     NIX_CFLAGS_COMPILE = toString [
