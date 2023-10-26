From: "ljrk0" <ljrk0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atuin: 16.0.0 -> 17.0.1
Date: Thu, 26 Oct 2023 16:20:24 +0000
Message-ID: <263530.c1781442581@nixpkgs.nixlore.dev>
In-Reply-To: <263530@nixpkgs.nixlore.dev>
References: <263530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263530#issuecomment-1781442581
X-GitHub-Login: ljrk0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could fix this:
> ```
> Function called without required argument "AppKit"
> ```
Now everything builds successfully.  Patch:
```patch
From baf4bb8a715a2fe435704fd9a7d22ed773255dc0 Mon Sep 17 00:00:00 2001
From: =?UTF-8?q?Janis=20K=C3=B6nig?= <janis.koenig@intcube.io>
Date: Thu, 26 Oct 2023 18:09:13 +0200
Subject: [PATCH] Fix missing framework: AppKit

Error on aarch64-darwin:

	ld: framework not found AppKit
---
 pkgs/tools/misc/atuin/default.nix | 3 ++-
 pkgs/top-level/all-packages.nix   | 2 +-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/atuin/default.nix b/pkgs/tools/misc/atuin/default.nix
index 4ce035300400..4b1de31970fd 100644
--- a/pkgs/tools/misc/atuin/default.nix
+++ b/pkgs/tools/misc/atuin/default.nix
@@ -6,6 +6,7 @@
 , libiconv
 , Security
 , SystemConfiguration
+, AppKit
 , nixosTests
 }:
 
@@ -28,7 +29,7 @@ rustPlatform.buildRustPackage rec {
 
   nativeBuildInputs = [ installShellFiles ];
 
-  buildInputs = lib.optionals stdenv.isDarwin [ libiconv Security SystemConfiguration ];
+  buildInputs = lib.optionals stdenv.isDarwin [ libiconv Security SystemConfiguration AppKit ];
 
   postInstall = ''
     installShellCompletion --cmd atuin \
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 365bde606773..8fa6f73e5543 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -285,7 +285,7 @@ with pkgs;
   _0x =  callPackage ../tools/misc/0x { };
 
   atuin = callPackage ../tools/misc/atuin {
-    inherit (darwin.apple_sdk.frameworks) Security SystemConfiguration;
+    inherit (darwin.apple_sdk.frameworks) Security SystemConfiguration AppKit;
   };
 
   automatic-timezoned = callPackage ../tools/system/automatic-timezoned { };
-- 
2.39.3 (Apple Git-145)
```
EDIT: Haha, @R-VdP beat me to it by the second :'D
