From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] electron_34-bin: remove fix for read out of range on aarch64 16k pages systems
Date: Sat, 08 Mar 2025 16:03:03 +0000
Message-ID: <388242.patch.ae5cd44bee29@nixpkgs.nixlore.dev>
In-Reply-To: <388242@nixpkgs.nixlore.dev>
References: <388242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388242/commits/ae5cd44bee2903b1e7d064102043e352fe00f832
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cleanup, because electron 34.3.0 and 33.4.1 already contain the fix
upstream and have reached nixpkgs master.

https://github.com/electron/electron/releases/tag/v34.3.0
https://github.com/electron/electron/pull/45571
https://github.com/electron/electron/releases/tag/v33.4.1
https://github.com/electron/electron/pull/45602
---
 pkgs/development/tools/electron/binary/generic.nix | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/generic.nix b/pkgs/development/tools/electron/binary/generic.nix
index 97b2001a057f..fc3c38e5b73a 100644
--- a/pkgs/development/tools/electron/binary/generic.nix
+++ b/pkgs/development/tools/electron/binary/generic.nix
@@ -128,13 +128,6 @@ let
     vulkan-loader
   ];
 
-  # Fix read out of range on aarch64 16k pages builds
-  # https://github.com/NixOS/nixpkgs/pull/365364
-  # https://github.com/NixOS/nixpkgs/pull/380991
-  # Can likely be removed when v34.2.1 (or v32.3.0?) releases:
-  # https://github.com/electron/electron/pull/45571
-  needsAarch64PageSizeFix = lib.versionAtLeast version "34" && stdenv.hostPlatform.isAarch64;
-
   linux = finalAttrs: {
     buildInputs = [
       glib
@@ -162,8 +155,7 @@ let
 
     preFixup = ''
       makeWrapper "$out/libexec/electron/electron" $out/bin/electron \
-        "''${gappsWrapperArgs[@]}" \
-        ${lib.optionalString needsAarch64PageSizeFix "--add-flags '--js-flags=--no-decommit-pooled-pages'"}
+        "''${gappsWrapperArgs[@]}"
     '';
 
     postFixup = ''
