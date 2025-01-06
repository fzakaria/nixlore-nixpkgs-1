From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] freerdp{,3}: remove obsolete `TARGET_OS_*` workaround
Date: Mon, 06 Jan 2025 00:50:46 +0000
Message-ID: <371310.patch.4ba8d9956e1b@nixpkgs.nixlore.dev>
In-Reply-To: <371310@nixpkgs.nixlore.dev>
References: <371310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371310/commits/4ba8d9956e1b89be0544258996decafd172c3066
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/remote/freerdp/3.nix       | 2 --
 pkgs/applications/networking/remote/freerdp/default.nix | 2 --
 2 files changed, 4 deletions(-)

diff --git a/pkgs/applications/networking/remote/freerdp/3.nix b/pkgs/applications/networking/remote/freerdp/3.nix
index 26c0567c666e..c40db22191e1 100644
--- a/pkgs/applications/networking/remote/freerdp/3.nix
+++ b/pkgs/applications/networking/remote/freerdp/3.nix
@@ -197,8 +197,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   env.NIX_CFLAGS_COMPILE = toString (
     lib.optionals stdenv.hostPlatform.isDarwin [
-      "-DTARGET_OS_IPHONE=0"
-      "-DTARGET_OS_WATCH=0"
       "-include AudioToolbox/AudioToolbox.h"
     ]
     ++ lib.optionals stdenv.cc.isClang [
diff --git a/pkgs/applications/networking/remote/freerdp/default.nix b/pkgs/applications/networking/remote/freerdp/default.nix
index e586c0e89c27..923aeea8db2f 100644
--- a/pkgs/applications/networking/remote/freerdp/default.nix
+++ b/pkgs/applications/networking/remote/freerdp/default.nix
@@ -217,8 +217,6 @@ stdenv.mkDerivation rec {
 
   env.NIX_CFLAGS_COMPILE = toString (
     lib.optionals stdenv.hostPlatform.isDarwin [
-      "-DTARGET_OS_IPHONE=0"
-      "-DTARGET_OS_WATCH=0"
       "-include AudioToolbox/AudioToolbox.h"
     ]
     ++ lib.optionals stdenv.cc.isClang [
