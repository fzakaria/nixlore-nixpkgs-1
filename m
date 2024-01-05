From: "Zzy Wysm" <51676322+zzywysm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kernel: update hardening options
Date: Fri, 05 Jan 2024 19:33:49 +0000
Message-ID: <278993.patch.5b405d0f3b70@nixpkgs.nixlore.dev>
In-Reply-To: <278993@nixpkgs.nixlore.dev>
References: <278993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278993/commits/5b405d0f3b706f05139c4990ac789f8a265c2812
X-GitHub-Login: zzywysm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds "relro" to hardeningDisable because its presence causes many warnings to be generated on aarch64 kernel builds.

We remove "stackprotector", "fortify", and "pic" because the corresponding kernel configuration options (CONFIG_STACKPROTECTOR, CONFIG_FORTIFY_SOURCE, and CONFIG_RELOCATABLE) are all enabled by default in NixOS's kernel.
---
 pkgs/os-specific/linux/kernel/manual-config.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index 2ba31fbc9789..6087b449e5f7 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -371,7 +371,7 @@ stdenv.mkDerivation ((drvAttrs config stdenv.hostPlatform.linux-kernel kernelPat
       ++ optional  (lib.versionAtLeast version "5.8")  elfutils
       ;
 
-  hardeningDisable = [ "bindnow" "format" "fortify" "stackprotector" "pic" "pie" ];
+  hardeningDisable = [ "bindnow" "format" "pie" "relro" ];
 
   # Absolute paths for compilers avoid any PATH-clobbering issues.
   makeFlags = [
