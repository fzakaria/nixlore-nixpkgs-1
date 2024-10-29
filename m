From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] openmolcas: properly build shared libs.
Date: Tue, 29 Oct 2024 10:38:00 +0000
Message-ID: <352074.patch.adaaba7b85d0@nixpkgs.nixlore.dev>
In-Reply-To: <352074@nixpkgs.nixlore.dev>
References: <352074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352074/commits/adaaba7b85d075db62cb790d0a5d2fe4b86bc366
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove unneeded static libs when build as static build.
---
 pkgs/applications/science/chemistry/openmolcas/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/science/chemistry/openmolcas/default.nix b/pkgs/applications/science/chemistry/openmolcas/default.nix
index 76192e4d4de9..d67ecf21d7f1 100644
--- a/pkgs/applications/science/chemistry/openmolcas/default.nix
+++ b/pkgs/applications/science/chemistry/openmolcas/default.nix
@@ -109,6 +109,8 @@ stdenv.mkDerivation rec {
     (lib.strings.cmakeBool "DMRG" enableQcmaquis)
     (lib.strings.cmakeBool "NEVPT2" enableQcmaquis)
     "-DCMAKE_SKIP_BUILD_RPATH=ON"
+    (lib.strings.cmakeBool "BUILD_STATIC_LIBS" stdenv.hostPlatform.isStatic)
+    (lib.strings.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
   ] ++ lib.optionals (blas-ilp64.passthru.implementation == "openblas") [
     "-DOPENBLASROOT=${blas-ilp64.passthru.provider.dev}"
     "-DLINALG=OpenBLAS"
