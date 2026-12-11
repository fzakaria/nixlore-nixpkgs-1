From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] xfitter: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:23:56 +0000
Message-ID: <601010.patch.b60e3f0a5956@nixpkgs.nixlore.dev>
In-Reply-To: <601010@nixpkgs.nixlore.dev>
References: <601010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601010/commits/b60e3f0a595675f6f4a3d22de85a539955850a9e
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xfitter/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/xf/xfitter/package.nix b/pkgs/by-name/xf/xfitter/package.nix
index d2ec7e879f75..9bce1705ea7d 100644
--- a/pkgs/by-name/xf/xfitter/package.nix
+++ b/pkgs/by-name/xf/xfitter/package.nix
@@ -38,6 +38,9 @@ stdenv.mkDerivation {
     ./0001-src-GetChisquare.f-use-correct-types-in-calls-to-DSY.patch
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     gfortran
@@ -60,6 +63,17 @@ stdenv.mkDerivation {
   ]
   ++ lib.optional (stdenv.hostPlatform.libc == "glibc") libtirpc;
 
+  # Bundled find modules look for these with find_program
+  cmakeFlags = [
+    "-Dgsl-config=${lib.getExe' (lib.getDev gsl) "gsl-config"}"
+    "-Dqcdnum-config=${lib.getExe' qcdnum "qcdnum-config"}"
+    "-Dlhapdf-config=${lib.getExe' lhapdf "lhapdf-config"}"
+    "-Dapplgrid-config=${lib.getExe' applgrid "applgrid-config"}"
+    "-Dapfelgrid-config=${lib.getExe' apfelgrid "apfelgrid-config"}"
+    "-Dapfel-config=${lib.getExe' apfel "apfel-config"}"
+    "-Droot-config=${lib.getExe' root "root-config"}"
+  ];
+
   preConfigure = ''
     substituteInPlace "CMakeLists.txt" \
       --replace-fail 'cmake_minimum_required(VERSION 2.8.12.2)' \
