From: "zzywysm" <51676322+zzywysm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kernel: add relro to the list of disabled hardening flags
Date: Tue, 19 Dec 2023 16:03:06 +0000
Message-ID: <275442.patch.1ddc3a19e787@nixpkgs.nixlore.dev>
In-Reply-To: <275442@nixpkgs.nixlore.dev>
References: <275442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275442/commits/1ddc3a19e787158045208454fe7b12f129a8782b
X-GitHub-Login: zzywysm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The kernel is incompatible with relro binary hardening, as evidenced by the many instances of this warning in kernel build logs:

/nix/store/zzxh4c6lg7f04sav05h4hca94d4hch1m-binutils-2.40/bin/ld: warning: -z relro ignored

Disable relro to silence these warnings.
---
 pkgs/os-specific/linux/kernel/manual-config.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index 2ba31fbc9789..3cfd500b6f89 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -371,7 +371,7 @@ stdenv.mkDerivation ((drvAttrs config stdenv.hostPlatform.linux-kernel kernelPat
       ++ optional  (lib.versionAtLeast version "5.8")  elfutils
       ;
 
-  hardeningDisable = [ "bindnow" "format" "fortify" "stackprotector" "pic" "pie" ];
+  hardeningDisable = [ "bindnow" "format" "fortify" "stackprotector" "pic" "pie" "relro" ];
 
   # Absolute paths for compilers avoid any PATH-clobbering issues.
   makeFlags = [
