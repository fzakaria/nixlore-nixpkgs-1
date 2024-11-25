From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nfs-utils: make substitutions more robust, fix build on musl
Date: Mon, 25 Nov 2024 22:28:34 +0000
Message-ID: <359141.patch.47435da94905@nixpkgs.nixlore.dev>
In-Reply-To: <359141@nixpkgs.nixlore.dev>
References: <359141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359141/commits/47435da94905d600ce9c98082181877440887f0a
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

replace-fail will complain if there was no occurance of the search
string.

The sed invocation, which was previously used to insert an include at the top of support/nsm/rpc.c has been unnecessary since several releases
but this went unnoticed.

Change-Id: I9cf589b91dc89135bd7e4e24f85ff04cf953f74b
Signed-off-by: Yureka <yureka@cyberchaos.dev>
---
 pkgs/by-name/nf/nfs-utils/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/nf/nfs-utils/package.nix b/pkgs/by-name/nf/nfs-utils/package.nix
index 5f0e62b1b811..0b4827a19b6d 100644
--- a/pkgs/by-name/nf/nfs-utils/package.nix
+++ b/pkgs/by-name/nf/nfs-utils/package.nix
@@ -64,21 +64,19 @@ stdenv.mkDerivation rec {
   postPatch =
     ''
       patchShebangs tests
-      sed -i "s,/usr/sbin,$out/bin,g" utils/statd/statd.c
+      substituteInPlace utils/statd/statd.c --replace-fail "/usr/sbin" "$out/bin"
       sed -i "s,^PATH=.*,PATH=$out/bin:${statdPath}," utils/statd/start-statd
 
       configureFlags="--with-start-statd=$out/bin/start-statd $configureFlags"
 
       substituteInPlace systemd/nfs-utils.service \
-        --replace "/bin/true" "${coreutils}/bin/true"
+        --replace-fail "/bin/true" "${coreutils}/bin/true"
 
       substituteInPlace tools/nfsrahead/Makefile.in systemd/Makefile.in \
-        --replace "/usr/lib/udev/rules.d/" "$out/lib/udev/rules.d/"
+        --replace-fail "/usr/lib/udev/rules.d/" "$out/lib/udev/rules.d/"
 
       substituteInPlace utils/mount/Makefile.in \
-        --replace "chmod 4511" "chmod 0511"
-
-      sed '1i#include <stdint.h>' -i support/nsm/rpc.c
+        --replace-fail "chmod 4511" "chmod 0511"
     '';
 
   makeFlags = [
