From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_{17,18,git}.compiler-rt: revert to dynamic checks on older SDKs
Date: Sun, 05 May 2024 21:36:50 +0000
Message-ID: <309385.patch.491eb4bd0ecd@nixpkgs.nixlore.dev>
In-Reply-To: <309385@nixpkgs.nixlore.dev>
References: <309385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309385/commits/491eb4bd0ecdf7973d790ce000ad249dd3bf4b55
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

compiler-rt uses weak linkage for `_availability_version_check` as of
LLVM 17, but that means it requires the 10.15 SDK to link. Revert the
change on older SDKs, so they can continue using availability checks.
---
 .../development/compilers/llvm/17/default.nix | 36 +++++++++++++++++-
 .../development/compilers/llvm/18/default.nix | 37 ++++++++++++++++--
 .../compilers/llvm/git/default.nix            | 38 +++++++++++++++++--
 3 files changed, 103 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/compilers/llvm/17/default.nix b/pkgs/development/compilers/llvm/17/default.nix
index b4039540badf..4392a0f4149b 100644
--- a/pkgs/development/compilers/llvm/17/default.nix
+++ b/pkgs/development/compilers/llvm/17/default.nix
@@ -358,7 +358,23 @@ in let
         ../common/compiler-rt/darwin-plistbuddy-workaround.patch
         # See: https://github.com/NixOS/nixpkgs/pull/194634#discussion_r999829893
         # ../common/compiler-rt/armv7l-15.patch
-      ];
+      ]
+      ++ lib.optionals
+        (
+          stdenv.hostPlatform.isDarwin
+          && lib.versionAtLeast release_version "17"
+          && lib.versionOlder stdenv.hostPlatform.darwinSdkVersion "10.15"
+        )
+        [
+          # As of LLVM 17, compiler-rt weakly links `_availability_version_check` instead of looking it up at runtime.
+          # That causes link failures on older SDKs, so revert to using `dlsym` when the SDK isn’t new enough.
+          (fetchpatch {
+            url = "https://github.com/llvm/llvm-project/commit/b653a2823fe4b4c9c6d85cfe119f31d8e70c2fa0.patch";
+            hash = "sha256-OknHXQGalj7400ESm9wjmKFohpLyYmbwUdNCiQsp9sY=";
+            stripLen = 1;
+            revert = true;
+          })
+        ];
       inherit llvm_meta;
       stdenv = if stdenv.hostPlatform.useLLVM or false || (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isStatic)
                then overrideCC stdenv buildLlvmTools.clangNoCompilerRtWithLibc
@@ -378,7 +394,23 @@ in let
         ../common/compiler-rt/darwin-plistbuddy-workaround.patch
         # See: https://github.com/NixOS/nixpkgs/pull/194634#discussion_r999829893
         # ../common/compiler-rt/armv7l-15.patch
-      ];
+      ]
+      ++ lib.optionals
+        (
+          stdenv.hostPlatform.isDarwin
+          && lib.versionAtLeast release_version "17"
+          && lib.versionOlder stdenv.hostPlatform.darwinSdkVersion "10.15"
+        )
+        [
+          # As of LLVM 17, compiler-rt weakly links `_availability_version_check` instead of looking it up at runtime.
+          # That causes link failures on older SDKs, so revert to using `dlsym` when the SDK isn’t new enough.
+          (fetchpatch {
+            url = "https://github.com/llvm/llvm-project/commit/b653a2823fe4b4c9c6d85cfe119f31d8e70c2fa0.patch";
+            hash = "sha256-OknHXQGalj7400ESm9wjmKFohpLyYmbwUdNCiQsp9sY=";
+            stripLen = 1;
+            revert = true;
+          })
+        ];
       inherit llvm_meta;
       stdenv = if stdenv.hostPlatform.useLLVM or false
                then overrideCC stdenv buildLlvmTools.clangNoCompilerRt
diff --git a/pkgs/development/compilers/llvm/18/default.nix b/pkgs/development/compilers/llvm/18/default.nix
index 3c0e551791e5..8feb7fc3c01c 100644
--- a/pkgs/development/compilers/llvm/18/default.nix
+++ b/pkgs/development/compilers/llvm/18/default.nix
@@ -1,6 +1,6 @@
 { lowPrio, newScope, pkgs, lib, stdenv, cmake, ninja
 , preLibcCrossHeaders
-, libxml2, python3, fetchFromGitHub, substituteAll, overrideCC, wrapCCWith, wrapBintoolsWith
+, libxml2, python3, fetchFromGitHub, fetchpatch, substituteAll, overrideCC, wrapCCWith, wrapBintoolsWith
 , buildLlvmTools # tools, but from the previous stage, for cross
 , targetLlvmLibraries # libraries, but from the next stage, for cross
 , targetLlvm
@@ -354,7 +354,23 @@ in let
         ../common/compiler-rt/darwin-plistbuddy-workaround.patch
         # See: https://github.com/NixOS/nixpkgs/pull/194634#discussion_r999829893
         # ../common/compiler-rt/armv7l-15.patch
-      ];
+      ]
+      ++ lib.optionals
+        (
+          stdenv.hostPlatform.isDarwin
+          && lib.versionAtLeast release_version "17"
+          && lib.versionOlder stdenv.hostPlatform.darwinSdkVersion "10.15"
+        )
+        [
+          # As of LLVM 17, compiler-rt weakly links `_availability_version_check` instead of looking it up at runtime.
+          # That causes link failures on older SDKs, so revert to using `dlsym` when the SDK isn’t new enough.
+          (fetchpatch {
+            url = "https://github.com/llvm/llvm-project/commit/b653a2823fe4b4c9c6d85cfe119f31d8e70c2fa0.patch";
+            hash = "sha256-OknHXQGalj7400ESm9wjmKFohpLyYmbwUdNCiQsp9sY=";
+            stripLen = 1;
+            revert = true;
+          })
+        ];
       inherit llvm_meta;
       stdenv = if stdenv.hostPlatform.useLLVM or false || (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isStatic)
                then overrideCC stdenv buildLlvmTools.clangNoCompilerRtWithLibc
@@ -371,7 +387,22 @@ in let
         ../common/compiler-rt/darwin-plistbuddy-workaround.patch
         # See: https://github.com/NixOS/nixpkgs/pull/194634#discussion_r999829893
         # ../common/compiler-rt/armv7l-15.patch
-      ];
+      ]++ lib.optionals
+        (
+          stdenv.hostPlatform.isDarwin
+          && lib.versionAtLeast release_version "17"
+          && lib.versionOlder stdenv.hostPlatform.darwinSdkVersion "10.15"
+        )
+        [
+          # As of LLVM 17, compiler-rt weakly links `_availability_version_check` instead of looking it up at runtime.
+          # That causes link failures on older SDKs, so revert to using `dlsym` when the SDK isn’t new enough.
+          (fetchpatch {
+            url = "https://github.com/llvm/llvm-project/commit/b653a2823fe4b4c9c6d85cfe119f31d8e70c2fa0.patch";
+            hash = "sha256-OknHXQGalj7400ESm9wjmKFohpLyYmbwUdNCiQsp9sY=";
+            stripLen = 1;
+            revert = true;
+          })
+        ];
       inherit llvm_meta;
       stdenv = if stdenv.hostPlatform.useLLVM or false
                then overrideCC stdenv buildLlvmTools.clangNoCompilerRt
diff --git a/pkgs/development/compilers/llvm/git/default.nix b/pkgs/development/compilers/llvm/git/default.nix
index c995845fb6b3..7716194021bc 100644
--- a/pkgs/development/compilers/llvm/git/default.nix
+++ b/pkgs/development/compilers/llvm/git/default.nix
@@ -1,6 +1,6 @@
 { lowPrio, newScope, pkgs, lib, stdenv, cmake, ninja
 , preLibcCrossHeaders
-, libxml2, python3, fetchFromGitHub, substituteAll, overrideCC, wrapCCWith, wrapBintoolsWith
+, libxml2, python3, fetchFromGitHub, fetchpatch, substituteAll, overrideCC, wrapCCWith, wrapBintoolsWith
 , buildLlvmTools # tools, but from the previous stage, for cross
 , targetLlvmLibraries # libraries, but from the next stage, for cross
 , targetLlvm
@@ -359,7 +359,23 @@ in let
         ../common/compiler-rt/darwin-plistbuddy-workaround.patch
         # See: https://github.com/NixOS/nixpkgs/pull/194634#discussion_r999829893
         # ../common/compiler-rt/armv7l-15.patch
-      ];
+      ]
+      ++ lib.optionals
+        (
+          stdenv.hostPlatform.isDarwin
+          && lib.versionAtLeast release_version "17"
+          && lib.versionOlder stdenv.hostPlatform.darwinSdkVersion "10.15"
+        )
+        [
+          # As of LLVM 17, compiler-rt weakly links `_availability_version_check` instead of looking it up at runtime.
+          # That causes link failures on older SDKs, so revert to using `dlsym` when the SDK isn’t new enough.
+          (fetchpatch {
+            url = "https://github.com/llvm/llvm-project/commit/b653a2823fe4b4c9c6d85cfe119f31d8e70c2fa0.patch";
+            hash = "sha256-OknHXQGalj7400ESm9wjmKFohpLyYmbwUdNCiQsp9sY=";
+            stripLen = 1;
+            revert = true;
+          })
+        ];
       inherit llvm_meta;
       stdenv = if stdenv.hostPlatform.useLLVM or false || (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isStatic)
                then overrideCC stdenv buildLlvmTools.clangNoCompilerRtWithLibc
@@ -376,7 +392,23 @@ in let
         ../common/compiler-rt/darwin-plistbuddy-workaround.patch
         # See: https://github.com/NixOS/nixpkgs/pull/194634#discussion_r999829893
         # ../common/compiler-rt/armv7l-15.patch
-      ];
+      ]
+      ++ lib.optionals
+        (
+          stdenv.hostPlatform.isDarwin
+          && lib.versionAtLeast release_version "17"
+          && lib.versionOlder stdenv.hostPlatform.darwinSdkVersion "10.15"
+        )
+        [
+          # As of LLVM 17, compiler-rt weakly links `_availability_version_check` instead of looking it up at runtime.
+          # That causes link failures on older SDKs, so revert to using `dlsym` when the SDK isn’t new enough.
+          (fetchpatch {
+            url = "https://github.com/llvm/llvm-project/commit/b653a2823fe4b4c9c6d85cfe119f31d8e70c2fa0.patch";
+            hash = "sha256-OknHXQGalj7400ESm9wjmKFohpLyYmbwUdNCiQsp9sY=";
+            stripLen = 1;
+            revert = true;
+          })
+        ];
       inherit llvm_meta;
       stdenv = if stdenv.hostPlatform.useLLVM or false
                then overrideCC stdenv buildLlvmTools.clangNoCompilerRt
