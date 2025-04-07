From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prefetch-yarn-deps: don't explicitly depend on nixForLinking
Date: Mon, 07 Apr 2025 18:54:40 +0000
Message-ID: <396889.patch.460cbc8c6cf0@nixpkgs.nixlore.dev>
In-Reply-To: <396889@nixpkgs.nixlore.dev>
References: <396889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396889/commits/460cbc8c6cf0c11cc849e719c90ff9000ae9ed3c
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See: https://github.com/NixOS/nixpkgs/pull/395147
---
 pkgs/build-support/node/fetch-yarn-deps/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/build-support/node/fetch-yarn-deps/default.nix b/pkgs/build-support/node/fetch-yarn-deps/default.nix
index 11497db66ecb..16cdee665d0d 100644
--- a/pkgs/build-support/node/fetch-yarn-deps/default.nix
+++ b/pkgs/build-support/node/fetch-yarn-deps/default.nix
@@ -18,7 +18,6 @@
   makeSetupHook,
   cacert,
   callPackage,
-  nixForLinking,
 }:
 
 let
@@ -55,7 +54,6 @@ in
           lib.makeBinPath [
             coreutils
             nix-prefetch-git
-            nixForLinking
           ]
         }
 
