From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/72] freebsd.libncurses-tinfo: remove dead code
Date: Sun, 17 Mar 2024 07:48:17 +0000
Message-ID: <296581.patch.cdca9d626896@nixpkgs.nixlore.dev>
In-Reply-To: <296581@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581/commits/cdca9d6268966f34d43ed986250cab00f9bdb44e
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/by-name/libncurses-tinfo.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/os-specific/bsd/freebsd/by-name/libncurses-tinfo.nix b/pkgs/os-specific/bsd/freebsd/by-name/libncurses-tinfo.nix
index 07882454d189..16b8ab9b16e1 100644
--- a/pkgs/os-specific/bsd/freebsd/by-name/libncurses-tinfo.nix
+++ b/pkgs/os-specific/bsd/freebsd/by-name/libncurses-tinfo.nix
@@ -9,8 +9,4 @@ mkDerivation {
     export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T -D_WCHAR_T"
     make $makeFlags "CFLAGS=-D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -I$BSDSRCDIR/contrib/ncurses/ncurses -I$BSDSRCDIR/contrib/ncurses/include -I." ncurses_dll.h make_hash make_keys
   '';
-
-  #makeFlags = [
-  #  "STRIP=-s" # flag to install, not command
-  #] ++ lib.optional (!stdenv.hostPlatform.isFreeBSD) "MK_WERROR=no";
 }
