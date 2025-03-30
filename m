From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] llvmPackages_{12,13,14,15,16,17,18,19,20,git}.clang: move env
Date: Sun, 30 Mar 2025 05:43:12 +0000
Message-ID: <394532.patch.db2b164b0cc4@nixpkgs.nixlore.dev>
In-Reply-To: <394532@nixpkgs.nixlore.dev>
References: <394532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394532/commits/db2b164b0cc4ec9626166b189de5ddc5cb09337b
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/common/clang/default.nix       | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/clang/default.nix b/pkgs/development/compilers/llvm/common/clang/default.nix
index 0086531fb8de..1c07899d591f 100644
--- a/pkgs/development/compilers/llvm/common/clang/default.nix
+++ b/pkgs/development/compilers/llvm/common/clang/default.nix
@@ -207,6 +207,12 @@ let
       cp bin/{clang-tblgen,clang-tidy-confusable-chars-gen} $dev/bin
     '');
 
+    env = lib.optionalAttrs (stdenv.buildPlatform != stdenv.hostPlatform && !stdenv.hostPlatform.useLLVM && lib.versionAtLeast release_version "15") {
+      # The following warning is triggered with (at least) gcc >=
+      # 12, but appears to occur only for cross compiles.
+      NIX_CFLAGS_COMPILE = "-Wno-maybe-uninitialized";
+    };
+
     passthru = {
       inherit libllvm;
       isClang = true;
@@ -279,12 +285,5 @@ let
     '';
   } else {
     ninjaFlags = [ "docs-clang-man" ];
-  }))
-  // (lib.optionalAttrs (lib.versionAtLeast release_version "15") {
-    env = lib.optionalAttrs (stdenv.buildPlatform != stdenv.hostPlatform && !stdenv.hostPlatform.useLLVM) {
-      # The following warning is triggered with (at least) gcc >=
-      # 12, but appears to occur only for cross compiles.
-      NIX_CFLAGS_COMPILE = "-Wno-maybe-uninitialized";
-    };
-  }));
+  })));
 in self
