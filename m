From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] spacebar: switch to apple-sdk_12
Date: Tue, 05 Nov 2024 03:09:36 +0000
Message-ID: <353749.patch.b909deee7fd9@nixpkgs.nixlore.dev>
In-Reply-To: <353749@nixpkgs.nixlore.dev>
References: <353749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353749/commits/b909deee7fd9682cb4584e727e2fb3b3348ddc99
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/spacebar/default.nix | 10 ++--------
 pkgs/top-level/all-packages.nix              |  2 --
 2 files changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/os-specific/darwin/spacebar/default.nix b/pkgs/os-specific/darwin/spacebar/default.nix
index 3fa7ccacf77d..535b8d5876d8 100644
--- a/pkgs/os-specific/darwin/spacebar/default.nix
+++ b/pkgs/os-specific/darwin/spacebar/default.nix
@@ -2,10 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  Carbon,
-  Cocoa,
-  ScriptingBridge,
-  SkyLight,
+  apple-sdk_12,
 }:
 
 stdenv.mkDerivation rec {
@@ -20,10 +17,7 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [
-    Carbon
-    Cocoa
-    ScriptingBridge
-    SkyLight
+    apple-sdk_12
   ];
 
   installPhase = ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 324161235eb4..b6ac30d7930e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12334,8 +12334,6 @@ with pkgs;
   somebar = callPackage ../applications/misc/somebar { };
 
   spacebar = callPackage ../os-specific/darwin/spacebar {
-    inherit (darwin.apple_sdk.frameworks)
-      Carbon Cocoa ScriptingBridge SkyLight;
   };
 
   speech-denoiser = callPackage ../applications/audio/speech-denoiser { };
