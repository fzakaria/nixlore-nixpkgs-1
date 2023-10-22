From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/34] flutter: Add platform artifact derivations to cacheDir passthru
Date: Sun, 22 Oct 2023 18:48:56 +0000
Message-ID: <262789.patch.17a034deaf62@nixpkgs.nixlore.dev>
In-Reply-To: <262789@nixpkgs.nixlore.dev>
References: <262789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262789/commits/17a034deaf62ad70fc7b4744dcbdd02610c63893
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/flutter/wrapper.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/flutter/wrapper.nix b/pkgs/development/compilers/flutter/wrapper.nix
index 5d8f21629f9e..2da1140889ee 100644
--- a/pkgs/development/compilers/flutter/wrapper.nix
+++ b/pkgs/development/compilers/flutter/wrapper.nix
@@ -46,7 +46,7 @@
 let
   supportsLinuxDesktopTarget = builtins.elem "linux" supportedTargetPlatforms;
 
-  mkPlatformArtifacts = platform:
+  platformArtifacts = lib.genAttrs supportedTargetPlatforms (platform:
     (callPackage ./artifacts/prepare-artifacts.nix {
       src = callPackage ./artifacts/fetch-artifacts.nix {
         inherit platform;
@@ -62,15 +62,16 @@ let
       if builtins.pathExists ./artifacts/overrides/${platform}.nix
       then callPackage ./artifacts/overrides/${platform}.nix { }
       else ({ ... }: { })
-    );
+    ));
 
-  cacheDir = symlinkJoin {
+  cacheDir = symlinkJoin rec {
     name = "flutter-cache-dir";
-    paths = map mkPlatformArtifacts supportedTargetPlatforms;
+    paths = builtins.attrValues platformArtifacts;
     postBuild = ''
       mkdir -p "$out/bin/cache"
       ln -s '${flutter}/bin/cache/dart-sdk' "$out/bin/cache"
     '';
+    passthru.platform = platformArtifacts;
   };
 
   # By default, Flutter stores downloaded files (such as the Pub cache) in the SDK directory.
