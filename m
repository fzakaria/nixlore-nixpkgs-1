From: "s1341" <github@shmarya.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] llvm: missing stage
Date: Thu, 16 Nov 2023 07:01:05 +0000
Message-ID: <267814.patch.f5f19b59de83@nixpkgs.nixlore.dev>
In-Reply-To: <267814@nixpkgs.nixlore.dev>
References: <267814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267814/commits/f5f19b59de83e02427da5d95797b75f17cb13a9c
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/16/default.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/compilers/llvm/16/default.nix b/pkgs/development/compilers/llvm/16/default.nix
index 910e4cb9418b..6ae21af66ae2 100644
--- a/pkgs/development/compilers/llvm/16/default.nix
+++ b/pkgs/development/compilers/llvm/16/default.nix
@@ -275,6 +275,19 @@ nixSupport.cc-cflags = [
 ];
 };
 
+    clangNoLibcWithBasicRt = wrapCCWith rec {
+      cc = tools.clang-unwrapped;
+      libcxx = null;
+      bintools = bintoolsNoLibc';
+      extraPackages = [ targetLlvmLibraries.compiler-rt-no-libc ];
+      extraBuildCommands = mkExtraBuildCommandsNoLibc cc;
+      nixSupport.cc-cflags = [
+        "-rtlib=compiler-rt"
+        "-B${targetLlvmLibraries.compiler-rt-no-libc}/lib"
+        "-nostdlib++"
+      ];
+    };
+
       clangWithLibcAndNoRt = wrapCCWith rec {
         cc = tools.clang-unwrapped;
         libcxx = null;
