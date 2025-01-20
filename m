From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "Revert "pkgs/top-level/stage.nix: add pkgsLLVMLibc""
Date: Mon, 20 Jan 2025 15:30:44 +0000
Message-ID: <375330.patch.73e6b0204e93@nixpkgs.nixlore.dev>
In-Reply-To: <375330@nixpkgs.nixlore.dev>
References: <375330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375330/commits/73e6b0204e93c6e7f9c97838fde9af7965cf3ca3
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/default.nix     |  4 +++-
 lib/systems/inspect.nix     |  1 +
 lib/systems/parse.nix       |  3 +++
 pkgs/top-level/release.nix  |  4 ++++
 pkgs/top-level/variants.nix | 16 ++++++++++++++++
 5 files changed, 27 insertions(+), 1 deletion(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index 77247d269808..a71afed8918d 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -136,6 +136,8 @@ let
             "uclibc"
           else if final.isAndroid then
             "bionic"
+          else if final.isLLVMLibc then
+            "llvm"
           else if
             final.isLinux # default
           then
@@ -261,7 +263,7 @@ let
         # don't support dynamic linking, but don't get the `staticMarker`.
         # `pkgsStatic` sets `isStatic=true`, so `pkgsStatic.hostPlatform` always
         # has the `staticMarker`.
-        isStatic = final.isWasi || final.isRedox;
+        isStatic = final.isWasi || final.isRedox || final.isLLVMLibc;
 
         # Just a guess, based on `system`
         inherit
diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
index 65fdb9ee1959..3583fbf45504 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -395,6 +395,7 @@ rec {
         uclibceabi
         uclibceabihf
       ];
+    isLLVMLibc = [ { abi = abis.llvm; } ];
 
     isEfi = [
       {
diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 0dfd91b7bb76..ec773c824def 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -740,6 +740,9 @@ rec {
     };
     uclibc = { };
 
+    # LLVM libc
+    llvm = { };
+
     unknown = { };
   };
 
diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index ff45ccee7bce..02fb7d36606a 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -380,6 +380,10 @@ let
           "x86_64-linux"
           "aarch64-linux"
         ];
+        pkgsLLVMLibc.stdenv = [
+          "x86_64-linux"
+          "aarch64-linux"
+        ];
         pkgsArocc.stdenv = [
           "x86_64-linux"
           "aarch64-linux"
diff --git a/pkgs/top-level/variants.nix b/pkgs/top-level/variants.nix
index b4e970f98a34..19f39b39bcfc 100644
--- a/pkgs/top-level/variants.nix
+++ b/pkgs/top-level/variants.nix
@@ -39,6 +39,22 @@ self: super: {
     };
   };
 
+  pkgsLLVMLibc = nixpkgsFun {
+    overlays = [
+      (self': super': {
+        pkgsLLVMLibc = super';
+      })
+    ]
+    ++ overlays;
+    # Bootstrap a cross stdenv using LLVM libc.
+    # This is currently not possible when compiling natively,
+    # so we don't need to check hostPlatform != buildPlatform.
+    crossSystem = stdenv.hostPlatform // {
+      config = lib.systems.parse.tripleFromSystem (makeLLVMParsedPlatform stdenv.hostPlatform.parsed);
+      libc = "llvm";
+    };
+  };
+
   pkgsArocc = nixpkgsFun {
     overlays = [
       (self': super': {
