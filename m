From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] stdenv: use bolt hook
Date: Tue, 21 Jan 2025 06:09:02 +0000
Message-ID: <375435.patch.402049d1a6e2@nixpkgs.nixlore.dev>
In-Reply-To: <375435@nixpkgs.nixlore.dev>
References: <375435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375435/commits/402049d1a6e26ca8bb492bc9ba7f9205823a9d62
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/default.nix                   | 2 ++
 pkgs/build-support/cc-wrapper/default.nix | 8 ++++++++
 pkgs/stdenv/cross/default.nix             | 3 +++
 3 files changed, 13 insertions(+)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index ce257d5307b6..d46722701a5b 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -104,6 +104,8 @@ let
           # Derived meta-data
           useLLVM = final.isFreeBSD || final.isOpenBSD;
 
+          useBolt = false;
+
           libc =
             if final.isDarwin then
               "libSystem"
diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 3138498e3682..b7744f311704 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -845,6 +845,14 @@ stdenvNoCC.mkDerivation {
       substituteAll ${./add-clang-cc-cflags-before.sh} $out/nix-support/add-local-cc-cflags-before.sh
     ''
 
+    ###
+    ### Bolt support
+    ### Binaries need to be linked with relocations.
+    ###
+    + optionalString targetPlatform.useBolt ''
+      echo " --emit-relocs" >> $out/nix-support/cc-ldflags
+    ''
+
     ##
     ## Extra custom steps
     ##
diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
index 69ea14be5c83..eace479b806a 100644
--- a/pkgs/stdenv/cross/default.nix
+++ b/pkgs/stdenv/cross/default.nix
@@ -69,6 +69,9 @@ lib.init bootStages
           extraNativeBuildInputs =
             old.extraNativeBuildInputs
             ++ lib.optionals (hostPlatform.isLinux && !buildPlatform.isLinux) [ buildPackages.patchelf ]
+            ++ lib.optionals hostPlatform.useBolt [
+              buildPackages.llvmPackages.bolt
+            ]
             ++ lib.optional (
               let
                 f =
