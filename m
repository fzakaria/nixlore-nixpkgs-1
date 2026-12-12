From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] hypre: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:50:05 +0000
Message-ID: <601282.patch.4ea64a76e6c1@nixpkgs.nixlore.dev>
In-Reply-To: <601282@nixpkgs.nixlore.dev>
References: <601282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601282/commits/4ea64a76e6c14b292ad84246b0dc1265b05383c7
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hypre/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/hy/hypre/package.nix b/pkgs/by-name/hy/hypre/package.nix
index 34cc564db103..212c4fee6aa0 100644
--- a/pkgs/by-name/hy/hypre/package.nix
+++ b/pkgs/by-name/hy/hypre/package.nix
@@ -53,11 +53,16 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail ''\'''${MPIEXEC_EXECUTABLE} ''${MPIEXEC_NUMPROC_FLAG} 1' ""
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     pkg-config
     gfortran
-  ];
+  ]
+  # mpicc and mpiexec for CMake FindMPI
+  ++ lib.optional mpiSupport mpi;
 
   propagatedBuildInputs = [
     (blas.override { inherit isILP64; })
