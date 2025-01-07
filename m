From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freebsd.compat: don't claim to work outside of Linux
Date: Tue, 07 Jan 2025 07:14:25 +0000
Message-ID: <371708.patch.63bbbe8a6ca5@nixpkgs.nixlore.dev>
In-Reply-To: <371708@nixpkgs.nixlore.dev>
References: <371708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371708/commits/63bbbe8a6ca560e007925a1203789349413eebcb
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/pkgs/compat/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/compat/package.nix b/pkgs/os-specific/bsd/freebsd/pkgs/compat/package.nix
index 961b31d0720a..57fec98d125a 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/compat/package.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/compat/package.nix
@@ -173,7 +173,7 @@ mkDerivation {
   # Compat is for making other platforms look like FreeBSD (e.g. to
   # build build-time dependencies for building FreeBSD packages). It is
   # not needed when building for FreeBSD.
-  meta.broken = stdenv.hostPlatform.isFreeBSD;
+  meta.platforms = lib.platforms.linux;
 
   alwaysKeepStatic = true;
 }
