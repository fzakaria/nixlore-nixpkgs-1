From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] darwin.postLinkSignHook: drop and add to darwin-aliases.nix
Date: Fri, 07 Mar 2025 20:18:13 +0000
Message-ID: <388016.patch.87ed486d4289@nixpkgs.nixlore.dev>
In-Reply-To: <388016@nixpkgs.nixlore.dev>
References: <388016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388016/commits/87ed486d4289df9b79f2f56b7f81a5229eb9d3d9
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ld64 in the updated bootstrap tools is capable of code-signing, so
this hook is no longer needed.
---
 .../signing-utils/post-link-sign-hook.nix       | 17 -----------------
 pkgs/stdenv/darwin/default.nix                  |  2 --
 pkgs/top-level/darwin-aliases.nix               |  3 +++
 pkgs/top-level/darwin-packages.nix              |  2 --
 4 files changed, 3 insertions(+), 21 deletions(-)
 delete mode 100644 pkgs/os-specific/darwin/signing-utils/post-link-sign-hook.nix

diff --git a/pkgs/os-specific/darwin/signing-utils/post-link-sign-hook.nix b/pkgs/os-specific/darwin/signing-utils/post-link-sign-hook.nix
deleted file mode 100644
index 785766984208..000000000000
--- a/pkgs/os-specific/darwin/signing-utils/post-link-sign-hook.nix
+++ /dev/null
@@ -1,17 +0,0 @@
-{
-  writeTextFile,
-  cctools,
-  sigtool,
-}:
-
-writeTextFile {
-  name = "post-link-sign-hook";
-  executable = true;
-
-  text = ''
-    if [ "$linkerOutput" != "/dev/null" ]; then
-      CODESIGN_ALLOCATE=${cctools}/bin/${cctools.targetPrefix}codesign_allocate \
-        ${sigtool}/bin/codesign -f -s - "$linkerOutput"
-    fi
-  '';
-}
diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index cfb99f593706..941da31b0cb5 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -647,8 +647,6 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
           selfDarwin: superDarwin: {
             signingUtils = prevStage.darwin.signingUtils.override { inherit (selfDarwin) sigtool; };
 
-            postLinkSignHook = prevStage.darwin.postLinkSignHook.override { inherit (selfDarwin) sigtool; };
-
             # Rewrap binutils with the real libSystem
             binutils = superDarwin.binutils.override {
               inherit (self) coreutils;
diff --git a/pkgs/top-level/darwin-aliases.nix b/pkgs/top-level/darwin-aliases.nix
index 5a6ac1b1eed6..2859188ccaab 100644
--- a/pkgs/top-level/darwin-aliases.nix
+++ b/pkgs/top-level/darwin-aliases.nix
@@ -85,4 +85,7 @@ mapAliases ({
   ### O ###
 
   opencflite = pkgs.opencflite; # added 2024-05-02
+
+  ### P ###
+  postLinkSignHook = throw "'darwin.postLinkSignHook' has been removed because it is obsolete"; # added 2025-02-23
 })
diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
index 91f6d001d877..1a1a457dcc38 100644
--- a/pkgs/top-level/darwin-packages.nix
+++ b/pkgs/top-level/darwin-packages.nix
@@ -192,8 +192,6 @@ makeScopeWithSplicing' {
 
       signingUtils = callPackage ../os-specific/darwin/signing-utils { };
 
-      postLinkSignHook = callPackage ../os-specific/darwin/signing-utils/post-link-sign-hook.nix { };
-
       autoSignDarwinBinariesHook = pkgs.makeSetupHook {
         name = "auto-sign-darwin-binaries-hook";
         propagatedBuildInputs = [ self.signingUtils ];
