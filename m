From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] hwinfo: fix cross compilation
Date: Tue, 03 Sep 2024 10:13:05 +0000
Message-ID: <339225.patch.d686ba03db74@nixpkgs.nixlore.dev>
In-Reply-To: <339225@nixpkgs.nixlore.dev>
References: <339225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339225/commits/d686ba03db744c4e29d5e672f4cfdf94e2448ff6
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hw/hwinfo/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hw/hwinfo/package.nix b/pkgs/by-name/hw/hwinfo/package.nix
index a034bf9b3773..14e922df1533 100644
--- a/pkgs/by-name/hw/hwinfo/package.nix
+++ b/pkgs/by-name/hw/hwinfo/package.nix
@@ -78,12 +78,18 @@ stdenv.mkDerivation (finalAttrs: {
     perl -pi -e 'undef $_ if /^C\s/..1' src/usb
     perl ./convert_hd src/pci
     perl ./convert_hd src/usb
-
-    make check_hd CC=$CC_FOR_BUILD
     popd
+
+    # build tools for build arch
+    make -C src/ids CC=$CC_FOR_BUILD -j $NIX_BUILD_CORES check_hd
+    make -C src/isdn/cdb CC=$CC_FOR_BUILD -j $NIX_BUILD_CORES isdn_cdb mk_isdnhwdb
   '';
 
-  makeFlags = [ "LIBDIR=/lib" ];
+  makeFlags = [
+    "LIBDIR=/lib"
+    "CC=${stdenv.cc.targetPrefix}cc"
+    "ARCH=${stdenv.hostPlatform.uname.processor}"
+  ];
   installFlags = [ "DESTDIR=$(out)" ];
 
   passthru = {
