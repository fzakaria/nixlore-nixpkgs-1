From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] mmseqs2: format with nixfmt
Date: Thu, 05 Dec 2024 10:50:23 +0000
Message-ID: <362040.patch.8680ed927c1c@nixpkgs.nixlore.dev>
In-Reply-To: <362040@nixpkgs.nixlore.dev>
References: <362040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362040/commits/8680ed927c1c21fcf099721d9f8728d8b3b1e7a0
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/biology/mmseqs2/default.nix       | 42 ++++++++++++-------
 1 file changed, 26 insertions(+), 16 deletions(-)

diff --git a/pkgs/applications/science/biology/mmseqs2/default.nix b/pkgs/applications/science/biology/mmseqs2/default.nix
index 0dbdf30ce3ab..220820c27bf0 100644
--- a/pkgs/applications/science/biology/mmseqs2/default.nix
+++ b/pkgs/applications/science/biology/mmseqs2/default.nix
@@ -1,17 +1,18 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-, xxd
-, perl
-, installShellFiles
-, enableAvx2 ? stdenv.hostPlatform.avx2Support
-, enableSse4_1 ? stdenv.hostPlatform.sse4_1Support
-, enableMpi ? false
-, mpi
-, openmp
-, zlib
-, bzip2
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  xxd,
+  perl,
+  installShellFiles,
+  enableAvx2 ? stdenv.hostPlatform.avx2Support,
+  enableSse4_1 ? stdenv.hostPlatform.sse4_1Support,
+  enableMpi ? false,
+  mpi,
+  openmp,
+  zlib,
+  bzip2,
 }:
 
 stdenv.mkDerivation rec {
@@ -25,14 +26,23 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-O7tx+gdVAmZLihPnWSo9RWNVzfPjI61LGY/XeaGHrI0=";
   };
 
-  nativeBuildInputs = [ cmake xxd perl installShellFiles ];
+  nativeBuildInputs = [
+    cmake
+    xxd
+    perl
+    installShellFiles
+  ];
   cmakeFlags =
     lib.optional enableAvx2 "-DHAVE_AVX2=1"
     ++ lib.optional enableSse4_1 "-DHAVE_SSE4_1=1"
     ++ lib.optional enableMpi "-DHAVE_MPI=1";
 
   buildInputs =
-    lib.optionals stdenv.cc.isClang [ openmp zlib bzip2 ]
+    lib.optionals stdenv.cc.isClang [
+      openmp
+      zlib
+      bzip2
+    ]
     ++ lib.optional enableMpi mpi;
 
   postInstall = ''
