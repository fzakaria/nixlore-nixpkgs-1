From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] util-linux: adopt
Date: Sat, 01 Mar 2025 23:54:04 +0000
Message-ID: <386257.patch.cdd88fefd4cc@nixpkgs.nixlore.dev>
In-Reply-To: <386257@nixpkgs.nixlore.dev>
References: <386257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386257/commits/cdd88fefd4cc070f064e5794153981adfb3bbd99
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ut/util-linux/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ut/util-linux/package.nix b/pkgs/by-name/ut/util-linux/package.nix
index 87ff9819f43f..719547bc59f0 100644
--- a/pkgs/by-name/ut/util-linux/package.nix
+++ b/pkgs/by-name/ut/util-linux/package.nix
@@ -193,12 +193,12 @@ stdenv.mkDerivation rec {
     hasCol = stdenv.hostPlatform.libc == "glibc";
   };
 
-  meta = with lib; {
+  meta = {
     homepage = "https://www.kernel.org/pub/linux/utils/util-linux/";
     description = "Set of system utilities for Linux";
     changelog = "https://mirrors.edge.kernel.org/pub/linux/utils/util-linux/v${lib.versions.majorMinor version}/v${version}-ReleaseNotes";
     # https://git.kernel.org/pub/scm/utils/util-linux/util-linux.git/tree/README.licensing
-    license = with licenses; [
+    license = with lib.licenses; [
       gpl2Only
       gpl2Plus
       gpl3Plus
@@ -207,7 +207,8 @@ stdenv.mkDerivation rec {
       bsdOriginalUC
       publicDomain
     ];
-    platforms = platforms.unix;
+    maintainers = with lib.maintainers; [ numinit ];
+    platforms = lib.platforms.unix;
     pkgConfigModules = [
       "blkid"
       "fdisk"
