From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corsix-th: 0.67 -> 0.68
Date: Mon, 14 Oct 2024 11:09:34 +0000
Message-ID: <348435.c2410887703@nixpkgs.nixlore.dev>
In-Reply-To: <348435@nixpkgs.nixlore.dev>
References: <348435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348435#issuecomment-2410887703
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@trofi Here's the patch to make it work on both `aarch64-darwin` and `x86_64-darwin`.

```patch
diff --git a/pkgs/games/corsix-th/default.nix b/pkgs/games/corsix-th/default.nix
index 57026e3c586d..4dee7418cb89 100644
--- a/pkgs/games/corsix-th/default.nix
+++ b/pkgs/games/corsix-th/default.nix
@@ -15,6 +15,8 @@
 , libiconv
 , Cocoa
 , CoreVideo
+, CoreMedia
+, VideoToolbox
 # Update
 , nix-update-script
 }:
@@ -51,6 +53,8 @@ stdenv.mkDerivation(finalAttrs: {
     libiconv
     Cocoa
     CoreVideo
+    CoreMedia
+    VideoToolbox
   ];
 
   cmakeFlags = [ "-Wno-dev" ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fd9030521407..be30cb38fc1d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34238,7 +34238,7 @@ with pkgs;
   colobot = callPackage ../games/colobot { };
 
   corsix-th = callPackage ../games/corsix-th {
-    inherit (darwin.apple_sdk.frameworks) Cocoa CoreVideo;
+    inherit (darwin.apple_sdk.frameworks) Cocoa CoreVideo CoreMedia VideoToolbox;
   };
 
   enigma = callPackage ../games/enigma { };
```
