From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] scx.rustscheds: use rustPlatform.bindgenHook
Date: Sat, 30 Nov 2024 13:44:35 +0000
Message-ID: <360427.patch.682cf788e1c7@nixpkgs.nixlore.dev>
In-Reply-To: <360427@nixpkgs.nixlore.dev>
References: <360427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360427/commits/682cf788e1c70474ea4e15caa87951ea367fcd69
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/scx/scx_rustscheds.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/scx/scx_rustscheds.nix b/pkgs/os-specific/linux/scx/scx_rustscheds.nix
index a5601cd4fcc1..3600735f31d6 100644
--- a/pkgs/os-specific/linux/scx/scx_rustscheds.nix
+++ b/pkgs/os-specific/linux/scx/scx_rustscheds.nix
@@ -25,6 +25,7 @@ rustPlatform.buildRustPackage {
   nativeBuildInputs = [
     pkg-config
     llvmPackages.clang
+    rustPlatform.bindgenHook
   ];
   buildInputs = [
     elfutils
@@ -33,7 +34,6 @@ rustPlatform.buildRustPackage {
   ];
 
   env = {
-    LIBCLANG_PATH = "${lib.getLib llvmPackages.libclang}/lib";
     BPF_CLANG = lib.getExe llvmPackages.clang;
     BPF_EXTRA_CFLAGS_PRE_INCL = lib.concatStringsSep " " [
       "-I${scx.cscheds.dev}/libbpf/src/usr/include"
