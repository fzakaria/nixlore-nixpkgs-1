From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] cc-wrapper: add lto support
Date: Fri, 18 Apr 2025 05:15:22 +0000
Message-ID: <399656.patch.2e408c24554b@nixpkgs.nixlore.dev>
In-Reply-To: <399656@nixpkgs.nixlore.dev>
References: <399656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399656/commits/2e408c24554bd41025b26f00be32e1d1a311db9d
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/default.nix                   | 1 +
 pkgs/build-support/cc-wrapper/default.nix | 9 +++++++++
 2 files changed, 10 insertions(+)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index a19972326195..4fe1954f7114 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -103,6 +103,7 @@ let
             throw "2022-05-23: isCompatible has been removed in favor of canExecute, refer to the 22.11 changelog for details";
           # Derived meta-data
           useLLVM = final.isFreeBSD || final.isOpenBSD;
+          useLTO = false;
 
           libc =
             if final.isDarwin then
diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 3138498e3682..c6e3cb0dc147 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -845,6 +845,15 @@ stdenvNoCC.mkDerivation {
       substituteAll ${./add-clang-cc-cflags-before.sh} $out/nix-support/add-local-cc-cflags-before.sh
     ''
 
+    ###
+    ### LTO support
+    ###
+
+    + optionalString (targetPlatform.useLTO) ''
+      echo " -flto -fuse-linker-plugin" >> $out/nix-support/cc-cflags
+      echo " -flto -fuse-linker-plugin" >> $out/nix-support/cc-ldflags
+    ''
+
     ##
     ## Extra custom steps
     ##
