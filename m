From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] libtommath: remove obsolete `TARGET_OS_*` workaround
Date: Mon, 06 Jan 2025 00:50:40 +0000
Message-ID: <371310.patch.6f62ff2261e1@nixpkgs.nixlore.dev>
In-Reply-To: <371310@nixpkgs.nixlore.dev>
References: <371310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371310/commits/6f62ff2261e1f750e4c0b4bb38fbdeef82aa5fc7
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtommath/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/li/libtommath/package.nix b/pkgs/by-name/li/libtommath/package.nix
index cfc07912e46d..296617e1ee38 100644
--- a/pkgs/by-name/li/libtommath/package.nix
+++ b/pkgs/by-name/li/libtommath/package.nix
@@ -29,10 +29,6 @@ stdenv.mkDerivation rec {
 
   makefile = "makefile.shared";
 
-  env.NIX_CFLAGS_COMPILE = lib.optionalString (
-    stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64
-  ) "-DTARGET_OS_IPHONE=0";
-
   enableParallelBuilding = true;
 
   meta = with lib; {
