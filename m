From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chatterino2: generalize expression; chatterino7: init at 7.5.2; chatterino2: 2.5.1 -> 2.5.2
Date: Sun, 05 Jan 2025 19:36:40 +0000
Message-ID: <371181.c2571729636@nixpkgs.nixlore.dev>
In-Reply-To: <371181@nixpkgs.nixlore.dev>
References: <371181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371181#issuecomment-2571729636
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably something like this could work?

```patch
diff --git a/pkgs/by-name/ch/chatterino2/package.nix b/pkgs/by-name/ch/chatterino2/package.nix
index a5537c0baa79..47465f8e93cb 100644
--- a/pkgs/by-name/ch/chatterino2/package.nix
+++ b/pkgs/by-name/ch/chatterino2/package.nix
@@ -18,7 +18,10 @@ let
       fetchSubmodules = true;
     };
 
-    passthru.updateScript = nix-update-script { };
+    passthru = {
+      common = args: callPackage ./common.nix args;
+      updateScript = nix-update-script { };
+    };
 
     meta = {
       description = "Chat client for Twitch chat";
diff --git a/pkgs/by-name/ch/chatterino7/package.nix b/pkgs/by-name/ch/chatterino7/package.nix
index 09060a72a90f..66573f4b4852 100644
--- a/pkgs/by-name/ch/chatterino7/package.nix
+++ b/pkgs/by-name/ch/chatterino7/package.nix
@@ -1,13 +1,13 @@
 {
   lib,
-  callPackage,
+  chatterino2,
   fetchFromGitHub,
   nix-update-script,
 }:
 
 let
   package =
-    (callPackage ../chatterino2/common.nix {
+    (chatterino2.common {
       enableAvifSupport = true;
     }).overrideAttrs
       {
```
