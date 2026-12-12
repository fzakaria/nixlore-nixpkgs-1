From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] siesta: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 09:08:27 +0000
Message-ID: <601206.patch.1194c856ff6e@nixpkgs.nixlore.dev>
In-Reply-To: <601206@nixpkgs.nixlore.dev>
References: <601206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601206/commits/1194c856ff6ebc5cb6fa88de77c153761ca8424b
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/siesta/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/siesta/package.nix b/pkgs/by-name/si/siesta/package.nix
index 2eca0f97e1f5..f7bbaffd8739 100644
--- a/pkgs/by-name/si/siesta/package.nix
+++ b/pkgs/by-name/si/siesta/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  bashNonInteractive,
   gfortran,
   blas,
   lapack,
@@ -43,14 +44,20 @@ stdenv.mkDerivation (finalAttrs: {
     updateScript = nix-update-script { };
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     ninja
     gfortran
     cmake
     pkg-config
-  ];
+  ]
+  # MPI compiler wrappers for FindMPI
+  ++ lib.optional useMpi mpi;
 
   buildInputs = [
+    bashNonInteractive # Shebang of ionplot.sh
     blas
     lapack
     readline
