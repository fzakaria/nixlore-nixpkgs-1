From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zfstools: support FreeBSD
Date: Fri, 14 Mar 2025 00:50:36 +0000
Message-ID: <389698.patch.029ff0e17e69@nixpkgs.nixlore.dev>
In-Reply-To: <389698@nixpkgs.nixlore.dev>
References: <389698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389698/commits/029ff0e17e693fde088905baba18045a14e7f2e4
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zf/zfstools/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zf/zfstools/package.nix b/pkgs/by-name/zf/zfstools/package.nix
index 49b34961841c..c11aafa65998 100644
--- a/pkgs/by-name/zf/zfstools/package.nix
+++ b/pkgs/by-name/zf/zfstools/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   ruby,
   zfs,
+  freebsd,
   makeWrapper,
 }:
 
@@ -30,7 +31,7 @@ stdenv.mkDerivation rec {
     for f in $out/bin/*; do
       wrapProgram $f \
         --set RUBYLIB $out/lib \
-        --prefix PATH : ${zfs}/bin
+        --prefix PATH : ${if stdenv.hostPlatform.isFreeBSD then freebsd.zfs else zfs}/bin
     done
   '';
 
@@ -43,6 +44,6 @@ stdenv.mkDerivation rec {
       for ZFS, which also supports auto snapshotting mysql databases.
     '';
     license = licenses.bsd2;
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.freebsd;
   };
 }
