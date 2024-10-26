From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] pythonPackages.mpi4py: remove openssh from checkInputs
Date: Sat, 26 Oct 2024 15:54:30 +0000
Message-ID: <351473.patch.a746d6a41198@nixpkgs.nixlore.dev>
In-Reply-To: <351473@nixpkgs.nixlore.dev>
References: <351473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351473/commits/a746d6a411980f1b8fa18ee58a8ce91ab67cc45d
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is taken care of by mpiCheckPhaseHook
---
 pkgs/development/python-modules/mpi4py/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/mpi4py/default.nix b/pkgs/development/python-modules/mpi4py/default.nix
index 1aba82440888..17d3a46a6fae 100644
--- a/pkgs/development/python-modules/mpi4py/default.nix
+++ b/pkgs/development/python-modules/mpi4py/default.nix
@@ -5,7 +5,6 @@
   cython,
   setuptools,
   mpi,
-  openssh,
   pytestCheckHook,
   mpiCheckPhaseHook,
 }:
@@ -37,7 +36,6 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
-    openssh
     mpiCheckPhaseHook
   ];
   # Most tests pass, (besides `test_spawn.py`), but when reaching ~80% tests
