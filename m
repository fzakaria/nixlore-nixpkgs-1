From: "Viktor Kleen" <viktor@kleen.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_8.libllvm: Prevent allocator segfaults on PowerPC
Date: Tue, 23 Jan 2024 14:11:26 +0000
Message-ID: <283226.patch.62508dbb1ed0@nixpkgs.nixlore.dev>
In-Reply-To: <283226@nixpkgs.nixlore.dev>
References: <283226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283226/commits/62508dbb1ed0a895fecc2bea8369557cffb9d182
X-GitHub-Login: vkleen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LLVM 9 introduced a fix to LLVM's memory allocator on PowerPC.
The underlying issue causes memory segmentation faults on at least
`powerpc64le-linux` in LLVM 8. Since the commit fixing the problem
applies cleanly to the affected LLVM versions, I added it as a patch.
---
 pkgs/development/compilers/llvm/8/llvm/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/llvm/8/llvm/default.nix b/pkgs/development/compilers/llvm/8/llvm/default.nix
index 7cef04347429..da1d20b0c23f 100644
--- a/pkgs/development/compilers/llvm/8/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/8/llvm/default.nix
@@ -117,7 +117,8 @@ in stdenv.mkDerivation (rec {
       relative = "llvm";
       hash = "sha256-XPbvNJ45SzjMGlNUgt/IgEvM2dHQpDOe6woUJY+nUYA=";
     })
-  ] ++ lib.optionals enablePolly [
+  ]
+  ++ lib.optionals enablePolly [
     ./gnu-install-dirs-polly.patch
     # Add missing isl header includess required to build LLVM 8 + Polly with clang 16.
     (fetchpatch {
@@ -127,7 +128,12 @@ in stdenv.mkDerivation (rec {
       extraPrefix = "tools/polly/lib/External/ppcg/";
       stripLen = 1;
     })
-  ];
+  ]
+  ++ lib.optional stdenv.targetPlatform.isPower (fetchpatch {
+    url = "https://github.com/llvm/llvm-project/commit/009d08f313c46915930ca617946033a487933b73.patch";
+    hash = "sha256-THvD8riHt3iqC+dHfNwFxOEe+i6/bsCMbvQSzvteXQY=";
+    relative = "llvm";
+  });
 
   postPatch = optionalString stdenv.isDarwin ''
     substituteInPlace cmake/modules/AddLLVM.cmake \
