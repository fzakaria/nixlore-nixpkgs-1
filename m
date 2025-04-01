From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] rocmPackages.llvm.clang-unwrapped: use replaceVars instead of substituteAll
Date: Tue, 01 Apr 2025 20:24:30 +0000
Message-ID: <395275.patch.9c45add79021@nixpkgs.nixlore.dev>
In-Reply-To: <395275@nixpkgs.nixlore.dev>
References: <395275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395275/commits/9c45add790213c6fae7c4d2fccb3c99f33916044
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/6/llvm/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/rocm-modules/6/llvm/default.nix b/pkgs/development/rocm-modules/6/llvm/default.nix
index dc2b3561936c..5131fc979df8 100644
--- a/pkgs/development/rocm-modules/6/llvm/default.nix
+++ b/pkgs/development/rocm-modules/6/llvm/default.nix
@@ -15,7 +15,7 @@
   zlib,
   gcc-unwrapped,
   glibc,
-  substituteAll,
+  replaceVars,
   libffi,
   libxml2,
   removeReferencesTo,
@@ -319,8 +319,7 @@ rec {
             })
             # FIXME: Needed due to https://github.com/NixOS/nixpkgs/issues/375431
             # Once we can switch to overrideScope this can be removed
-            (substituteAll {
-              src = ./../../../compilers/llvm/common/clang/clang-at-least-16-LLVMgold-path.patch;
+            (replaceVars ./../../../compilers/llvm/common/clang/clang-at-least-16-LLVMgold-path.patch {
               libllvmLibdir = "${llvm.lib}/lib";
             })
           ];
