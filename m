From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcelog: 180 -> 206
Date: Wed, 07 May 2025 22:12:08 +0000
Message-ID: <405075.patch.e74a8321ba40@nixpkgs.nixlore.dev>
In-Reply-To: <405075@nixpkgs.nixlore.dev>
References: <405075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405075/commits/e74a8321ba40a7dc6dd489cb9f3a753854354ee4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/andikleen/mcelog/compare/v180...v206
---
 pkgs/os-specific/linux/mcelog/default.nix | 25 ++++++++++++-----------
 1 file changed, 13 insertions(+), 12 deletions(-)

diff --git a/pkgs/os-specific/linux/mcelog/default.nix b/pkgs/os-specific/linux/mcelog/default.nix
index 28eb2ef55385..67876c2ce885 100644
--- a/pkgs/os-specific/linux/mcelog/default.nix
+++ b/pkgs/os-specific/linux/mcelog/default.nix
@@ -5,27 +5,28 @@
   util-linux,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "mcelog";
-  version = "180";
+  version = "206";
 
   src = fetchFromGitHub {
     owner = "andikleen";
     repo = "mcelog";
-    rev = "v${version}";
-    sha256 = "1xy1082c67yd48idg5vwvrw7yx74gn6jj2d9c67d0rh6yji091ki";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hBdi/rokSJMI6GQZd7apT5Jd2/WRMNgBMbDx8tLfeKc=";
   };
 
   postPatch = ''
+    patchShebangs .
     for i in mcelog.conf paths.h; do
-      substituteInPlace $i --replace /etc $out/etc
+      substituteInPlace $i --replace-fail "/etc" "$out/etc"
     done
     touch mcelog.conf.5 # avoid regeneration requiring Python
 
-    substituteInPlace Makefile --replace '"unknown"' '"${version}"'
+    substituteInPlace Makefile --replace-fail '"unknown"' '"${finalAttrs.version}"'
 
     for i in triggers/*; do
-      substituteInPlace $i --replace 'logger' '${util-linux}/bin/logger'
+      substituteInPlace $i --replace-fail 'logger' '${util-linux}/bin/logger'
     done
   '';
 
@@ -40,10 +41,10 @@ stdenv.mkDerivation rec {
   postInstall = ''
     mkdir -p $out/lib/systemd/system
     substitute mcelog.service $out/lib/systemd/system/mcelog.service \
-      --replace /usr/sbin $out/bin
+      --replace-fail "/usr/sbin" "$out/bin"
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Log x86 machine checks: memory, IO, and CPU hardware errors";
     mainProgram = "mcelog";
     longDescription = ''
@@ -55,7 +56,7 @@ stdenv.mkDerivation rec {
       errors are logged to /var/log/mcelog or syslog or the journal.
     '';
     homepage = "http://mcelog.org/";
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
   };
-}
+})
