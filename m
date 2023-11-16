From: "s1341" <github@shmarya.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] llvm: restore clangNoLibc
Date: Thu, 16 Nov 2023 07:01:01 +0000
Message-ID: <267814.patch.5591d3fce03a@nixpkgs.nixlore.dev>
In-Reply-To: <267814@nixpkgs.nixlore.dev>
References: <267814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267814/commits/5591d3fce03a6a568bafe96fe0cb2d96d08f1b1d
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/16/default.nix | 1 +
 pkgs/development/compilers/llvm/17/default.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/llvm/16/default.nix b/pkgs/development/compilers/llvm/16/default.nix
index 3b3fff69fe67..2d4ac03ed1fe 100644
--- a/pkgs/development/compilers/llvm/16/default.nix
+++ b/pkgs/development/compilers/llvm/16/default.nix
@@ -298,6 +298,7 @@ nixSupport.cc-cflags = [
         ];
       };
 
+      clangNoLibc = clangNoLibcNoRt;
       clangNoCompilerRtWithLibc = clangWithLibcAndNoRt;
     # Has to be in tools despite mostly being a library,
     # because we use a native helper executable from a
diff --git a/pkgs/development/compilers/llvm/17/default.nix b/pkgs/development/compilers/llvm/17/default.nix
index 520c1b77905b..51f6d2ce1680 100644
--- a/pkgs/development/compilers/llvm/17/default.nix
+++ b/pkgs/development/compilers/llvm/17/default.nix
@@ -293,6 +293,7 @@ in let
       ];
     };
 
+    clangNoLibc = clangNoLibcNoRt;
     clangNoCompilerRtWithLibc = clangWithLibcAndNoRt;
     # Has to be in tools despite mostly being a library,
     # because we use a native helper executable from a
