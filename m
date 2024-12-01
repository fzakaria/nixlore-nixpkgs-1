From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] ios-deploy: migrate to new apple-sdk pattern
Date: Sun, 01 Dec 2024 18:35:32 +0000
Message-ID: <360831.patch.5c2988371e99@nixpkgs.nixlore.dev>
In-Reply-To: <360831@nixpkgs.nixlore.dev>
References: <360831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360831/commits/5c2988371e99f84e34e8cfd4525e68fc7f6e0759
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/io/ios-deploy/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/io/ios-deploy/package.nix b/pkgs/by-name/io/ios-deploy/package.nix
index f25b119a1218..21b6fc5b4f9c 100644
--- a/pkgs/by-name/io/ios-deploy/package.nix
+++ b/pkgs/by-name/io/ios-deploy/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  darwin,
   testers,
 }:
 
@@ -20,10 +19,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-TVGC+f+1ow3b93CK3PhIL70le5SZxxb2ug5OkIg8XCA=";
   };
 
-  buildInputs = [
-    darwin.apple_sdk.frameworks.Foundation
-  ];
-
   buildPhase = ''
     runHook preBuild
 
