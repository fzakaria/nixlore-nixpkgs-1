From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pipewire: disable ldac when unavailable
Date: Thu, 15 Aug 2024 09:14:40 +0000
Message-ID: <334810.patch.b4a09f1f9d15@nixpkgs.nixlore.dev>
In-Reply-To: <334810@nixpkgs.nixlore.dev>
References: <334810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334810/commits/b4a09f1f9d1599478afadffa782a02690550447c
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ldacbt only supports little endian platforms.

This was mistakenly made unconditional when the ldacbtSupport option
was removed.  (It used to check availability in its default value.)

Fixes: 3cf28607c140 ("pipewire: remove superfluous args")
---
 pkgs/development/libraries/pipewire/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
index d9ddee2b1022..27b5eff1f1ae 100644
--- a/pkgs/development/libraries/pipewire/default.nix
+++ b/pkgs/development/libraries/pipewire/default.nix
@@ -160,7 +160,7 @@ stdenv.mkDerivation(finalAttrs: {
     # source code is not easily obtainable
     (lib.mesonEnable "bluez5-codec-lc3plus" false)
     (lib.mesonEnable "bluez5-codec-lc3" true)
-    (lib.mesonEnable "bluez5-codec-ldac" true)
+    (lib.mesonEnable "bluez5-codec-ldac" (lib.meta.availableOn stdenv.hostPlatform ldacbt))
     (lib.mesonEnable "opus" true)
     (lib.mesonOption "sysconfdir" "/etc")
     (lib.mesonEnable "raop" raopSupport)
