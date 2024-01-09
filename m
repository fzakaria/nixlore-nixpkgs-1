From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] what about cctools
Date: Tue, 09 Jan 2024 04:57:29 +0000
Message-ID: <279737.patch.48dd0cb97806@nixpkgs.nixlore.dev>
In-Reply-To: <279737@nixpkgs.nixlore.dev>
References: <279737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279737/commits/48dd0cb97806af6427a69c9693b04b00b07e6e3b
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tensorflow/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
index f7ee5b30a577..91d1cdfc3426 100644
--- a/pkgs/development/python-modules/tensorflow/default.nix
+++ b/pkgs/development/python-modules/tensorflow/default.nix
@@ -29,7 +29,7 @@
 , avx2Support  ? stdenv.hostPlatform.avx2Support
 , fmaSupport   ? stdenv.hostPlatform.fmaSupport
 # Darwin deps
-, Foundation, Security, cctools, llvmPackages_16, xcbuild
+, Foundation, Security, cctools, llvmPackages_16
 }:
 
 let
@@ -222,7 +222,7 @@ let
     nativeBuildInputs = [
       which pythonEnv cython perl protobuf-core protobuf-extra clang lndir
     ] ++ lib.optional cudaSupport addOpenGLRunpath
-    ++ lib.optional (stdenv.isDarwin) xcbuild;
+    ++ lib.optional (stdenv.isDarwin) cctools;
 
     buildInputs = [
       jemalloc
