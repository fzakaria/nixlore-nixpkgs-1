From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{12,13,14,15,16,17,18}.compiler-rt: fix build with clang 18
Date: Wed, 06 Nov 2024 05:39:47 +0000
Message-ID: <309405.c2458765594@nixpkgs.nixlore.dev>
In-Reply-To: <309405@nixpkgs.nixlore.dev>
References: <309405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309405#issuecomment-2458765594
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

since the llvm versions were unified this PR needs a little update. The diff below should work (tested with llvm13) and dropped llvm_12 given it is currently broken on darwin but the patch can be added back.  I can open a new PR if necessary.

updated compiler-rt diff
```diff
diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
index c3a98c1f063f..26b3a7977893 100644
--- a/pkgs/development/compilers/llvm/common/default.nix
+++ b/pkgs/development/compilers/llvm/common/default.nix
@@ -990,6 +990,14 @@ let
         ++ lib.optional (
           lib.versionAtLeast metadata.release_version "14" && lib.versionOlder metadata.release_version "18"
         ) (metadata.getVersionFile "compiler-rt/gnu-install-dirs.patch")
+        ++ lib.optional (
+          lib.versionAtLeast metadata.release_version "13" && lib.versionOlder metadata.release_version "18"
+          ) (fetchpatch {
+              name = "cfi_startproc-after-label.patch";
+              url = "https://github.com/llvm/llvm-project/commit/7939ce39dac0078fef7183d6198598b99c652c88.patch";
+              stripLen = 1;
+              hash = "sha256-tGqXsYvUllFrPa/r/dsKVlwx5IrcJGccuR1WAtUg7/o=";
+        })
         ++ [
           # ld-wrapper dislikes `-rpath-link //nix/store`, so we normalize away the
           # extra `/`.
```
