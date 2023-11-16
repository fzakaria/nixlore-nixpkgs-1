From: "s1341" <github@shmarya.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] llvm: More darwin fix
Date: Thu, 16 Nov 2023 07:01:03 +0000
Message-ID: <267814.patch.049a640932ee@nixpkgs.nixlore.dev>
In-Reply-To: <267814@nixpkgs.nixlore.dev>
References: <267814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267814/commits/049a640932eeabbee11bd46281db138ee51afe7c
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/16/default.nix | 6 ++++--
 pkgs/development/compilers/llvm/17/default.nix | 6 ++++--
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/llvm/16/default.nix b/pkgs/development/compilers/llvm/16/default.nix
index 2bf2943f0915..c2f057eabbff 100644
--- a/pkgs/development/compilers/llvm/16/default.nix
+++ b/pkgs/development/compilers/llvm/16/default.nix
@@ -325,8 +325,10 @@ inherit llvm_meta;
 libxcrypt = libxcrypt.override {
 stdenv =  overrideCC stdenv buildLlvmTools.clangWithLibcAndBasicRtAndLibcxx;
       };
-      stdenv = if stdenv.hostPlatform.useLLVM or false || (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isStatic)
-               then overrideCC stdenv buildLlvmTools.clangWithLibcAndBasicRtAndLibcxx
+      stdenv = if stdenv.hostPlatform.useLLVM or false
+      then  overrideCC stdenv buildLlvmTools.clangWithLibcAndBasicRtAndLibcxx
+      else if (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isStatic)
+      then overrideCC stdenv buildLlvmTools.clangWithLibcAndNoRt
                else stdenv;
     };
 
diff --git a/pkgs/development/compilers/llvm/17/default.nix b/pkgs/development/compilers/llvm/17/default.nix
index d57a2883e7ad..8ef17b3d8e08 100644
--- a/pkgs/development/compilers/llvm/17/default.nix
+++ b/pkgs/development/compilers/llvm/17/default.nix
@@ -314,8 +314,10 @@ in let
         }).overrideAttrs (old: {
           configureFlags = old.configureFlags ++ [ "--disable-symvers" ];
         });
-      stdenv = if stdenv.hostPlatform.useLLVM or false || (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isStatic)
-               then overrideCC stdenv buildLlvmTools.clangWithLibcAndBasicRtAndLibcxx
+      stdenv = if stdenv.hostPlatform.useLLVM or false
+      then  overrideCC stdenv buildLlvmTools.clangWithLibcAndBasicRtAndLibcxx
+      else if (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isStatic)
+      then overrideCC stdenv buildLlvmTools.clangWithLibcAndNoRt
                else stdenv;
     };
 
