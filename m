From: "Entscheider" <Entscheider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix clang resources in castxml to resolve missing standard header
Date: Sat, 27 Jan 2024 16:21:07 +0000
Message-ID: <284290.patch.a6a5b5f37bf5@nixpkgs.nixlore.dev>
In-Reply-To: <284290@nixpkgs.nixlore.dev>
References: <284290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284290/commits/a6a5b5f37bf5c61a74217797098fd0bbe6b9d19b
X-GitHub-Login: Entscheider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/castxml/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/castxml/default.nix b/pkgs/development/tools/castxml/default.nix
index 9bfe91677a2e..2c8f2caf5b4c 100644
--- a/pkgs/development/tools/castxml/default.nix
+++ b/pkgs/development/tools/castxml/default.nix
@@ -8,12 +8,14 @@
 , withManual ? true
 , withHTML ? true
 , llvmPackages
+, clang
 , python3
 }:
 
 let
   inherit (llvmPackages) libclang llvm;
   inherit (python3.pkgs) sphinx;
+  clangVersion = lib.getVersion clang;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "castxml";
@@ -45,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
-    "-DCLANG_RESOURCE_DIR=${libclang.dev}/"
+    "-DCLANG_RESOURCE_DIR=${clang.cc.lib}/lib/clang/${clangVersion}"
     "-DSPHINX_HTML=${if withHTML then "ON" else "OFF"}"
     "-DSPHINX_MAN=${if withManual then "ON" else "OFF"}"
   ];
