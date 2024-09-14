From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cc-wrapper: broaden `useCcForLibs` condition
Date: Sat, 14 Sep 2024 01:56:11 +0000
Message-ID: <341715.patch.6ea7767446b8@nixpkgs.nixlore.dev>
In-Reply-To: <341715@nixpkgs.nixlore.dev>
References: <341715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341715/commits/6ea7767446b8a8d271ae39fe00a845bf6a07affc
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hopefully `gcc7Stdenv` can handle this. Otherwise, this commit might
need to be reverted.
---
 pkgs/build-support/cc-wrapper/default.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 5fcd8d694f44..a28d03ea79fc 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -39,18 +39,8 @@
   # no trouble finding its own libraries.
   else if (cc.passthru.isFromBootstrapFiles or false) then false
 
-  # Add these flags when wrapping `xgcc` (the first compiler that nixpkgs builds)
-  else if (cc.passthru.isXgcc or false) then true
-
-  # Add these flags when wrapping `stdenv.cc`
-  else if (cc.stdenv.cc.cc.passthru.isXgcc or false) then true
-
-  # Do not add these flags in any other situation.  This is `false` mainly to
-  # prevent these flags from being added when wrapping *old* versions of gcc
-  # (e.g. `gcc6Stdenv`), since they will cause the old gcc to get `-B` and
-  # `-L` flags pointing at the new gcc's libstdc++ headers.  Example failure:
-  # https://hydra.nixos.org/build/213125495
-  else false
+  # Otherwise, add these flags.
+  else true
 
 # the derivation at which the `-B` and `-L` flags added by `useCcForLibs` will point
 , gccForLibs ? if useCcForLibs then cc else null
