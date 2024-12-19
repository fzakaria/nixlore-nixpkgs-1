From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lammps: Ease using cuda by automatically using correct stdenv
Date: Thu, 19 Dec 2024 13:15:38 +0000
Message-ID: <366528.patch.cfd773a632d0@nixpkgs.nixlore.dev>
In-Reply-To: <366528@nixpkgs.nixlore.dev>
References: <366528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366528/commits/cfd773a632d0c5ac73cfe1c602a480f1a930effb
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/lammps/lammps/issues/4420
---
 pkgs/by-name/la/lammps/package.nix | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/la/lammps/package.nix b/pkgs/by-name/la/lammps/package.nix
index b6e7b89b9134..ae14f320f55e 100644
--- a/pkgs/by-name/la/lammps/package.nix
+++ b/pkgs/by-name/la/lammps/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  cudaPackages,
   fetchFromGitHub,
   libpng,
   gzip,
@@ -44,9 +45,27 @@
   extraCmakeFlags ? { },
   # Extra `buildInputs` - meant for packages that require more inputs
   extraBuildInputs ? [ ],
+  # If false, the `stdenv` argument will be used no matter what is the state of
+  # extraCmakeFlags.GPU_API or config.cudaSupport . See logic for stdenv' below.
+  overrideStdenv ? true,
+# NOTE we intentionally don't support a general purpose `config.cudaSupport`
+# flag (that can be set globally for a Nixpkgs evaluation), as it makes the
+# logic of `buildInputs` and `cmakeFlags` too complicated.
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+let
+  # Ease adding CUDA support. See:
+  # https://github.com/lammps/lammps/issues/4420
+  stdenv' =
+    # Technically this is needed only if packages.GPU is true, but there is no
+    # reason for anyone to not set it if they don't also set
+    # extraCmakeFlags.GPU_API to `"cuda"`.
+    if overrideStdenv && (extraCmakeFlags.GPU_API or "opencl") == "cuda" then
+      cudaPackages.backendStdenv
+    else
+      stdenv;
+in
+stdenv'.mkDerivation (finalAttrs: {
   # LAMMPS has weird versioning convention. Updates should go smoothly with:
   # nix-update --commit lammps --version-regex 'stable_(.*)'
   version = "29Aug2024_update1";
