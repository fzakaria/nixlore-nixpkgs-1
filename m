From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sunxi-tools: cleanup and add update script
Date: Mon, 20 Jan 2025 07:06:38 +0000
Message-ID: <375258.patch.0579a32cad6c@nixpkgs.nixlore.dev>
In-Reply-To: <375258@nixpkgs.nixlore.dev>
References: <375258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375258/commits/0579a32cad6ce56e509578007f1b261fd98c6308
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/sunxi-tools/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/su/sunxi-tools/package.nix b/pkgs/by-name/su/sunxi-tools/package.nix
index 1f7184dcc0f3..075b94148822 100644
--- a/pkgs/by-name/su/sunxi-tools/package.nix
+++ b/pkgs/by-name/su/sunxi-tools/package.nix
@@ -6,6 +6,7 @@
   dtc,
   libusb1,
   zlib,
+  unstableGitUpdater,
 }:
 
 stdenv.mkDerivation {
@@ -38,11 +39,13 @@ stdenv.mkDerivation {
     "install-misc"
   ];
 
-  meta = with lib; {
+  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
+
+  meta = {
     description = "Tools for Allwinner SoC devices";
     homepage = "http://linux-sunxi.org/";
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ elitak ];
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.elitak ];
   };
 }
