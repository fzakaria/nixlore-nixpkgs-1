From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "gcc: disable symlink checks on cross + nolibc for now"
Date: Sat, 01 Feb 2025 16:14:42 +0000
Message-ID: <378569.patch.97a3367a330c@nixpkgs.nixlore.dev>
In-Reply-To: <378569@nixpkgs.nixlore.dev>
References: <378569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378569/commits/97a3367a330c6648d2bdf6036d960aface807651
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 3fd43d5d7494068b2c8a9d904406f64d430dd029.

The proper fix is now in.
---
 pkgs/development/compilers/gcc/common/builder.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/compilers/gcc/common/builder.nix b/pkgs/development/compilers/gcc/common/builder.nix
index 1cb2933977de..1a99835aa2bd 100644
--- a/pkgs/development/compilers/gcc/common/builder.nix
+++ b/pkgs/development/compilers/gcc/common/builder.nix
@@ -3,7 +3,6 @@
   stdenv,
   enableMultilib,
   targetConfig,
-  withoutTargetLibc,
 }:
 
 let
@@ -342,7 +341,4 @@ originalAttrs:
           ln -s $lib/lib $lib/$targetConfig/lib
         '';
   }
-  // lib.optionalAttrs ((stdenv.targetPlatform.config != stdenv.hostPlatform.config) && withoutTargetLibc) {
-    dontCheckForBrokenSymlinks = true;
-  }
 ))
