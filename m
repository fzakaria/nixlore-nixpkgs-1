From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] cudaModules.saxpy: Use lib.fileset
Date: Sun, 31 Mar 2024 07:00:39 +0000
Message-ID: <300428.patch.ed903aad64e3@nixpkgs.nixlore.dev>
In-Reply-To: <300428@nixpkgs.nixlore.dev>
References: <300428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300428/commits/ed903aad64e31a2424507932939ab2ab941295eb
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This prevents unnecessary rebuilds when the default.nix is changed in
any way.
---
 pkgs/development/cuda-modules/saxpy/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/cuda-modules/saxpy/default.nix b/pkgs/development/cuda-modules/saxpy/default.nix
index bc299dea006f..6d887d3c038d 100644
--- a/pkgs/development/cuda-modules/saxpy/default.nix
+++ b/pkgs/development/cuda-modules/saxpy/default.nix
@@ -14,7 +14,6 @@ let
     cudaVersion
     flags
     libcublas
-    setupCudaHook
     ;
   inherit (lib) getDev getLib getOutput;
 in
@@ -22,7 +21,10 @@ backendStdenv.mkDerivation {
   pname = "saxpy";
   version = "unstable-2023-07-11";
 
-  src = ./.;
+  src = lib.fileset.toSource {
+    root = ./.;
+    fileset = lib.fileset.difference ./. ./default.nix;
+  };
 
   strictDeps = true;
 
