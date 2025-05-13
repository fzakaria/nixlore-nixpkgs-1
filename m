From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildMozillaMach: reenable system-icu
Date: Tue, 13 May 2025 15:07:08 +0000
Message-ID: <406768.patch.7c4e6933f062@nixpkgs.nixlore.dev>
In-Reply-To: <406768@nixpkgs.nixlore.dev>
References: <406768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406768/commits/7c4e6933f062da23687758426d376548d304ebc7
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By appling a patch from chaotic-nyx linking against icu76 and newer works
again.

From Firefox 139 upstream uses icu77, but it already works today on
138.0.1.

https://bugzilla.mozilla.org/show_bug.cgi?id=1927380
(cherry picked from commit a8fe4053db91dc61ab699f5eee907ce80d691ad2)
---
 .../networking/browsers/firefox/common.nix         | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index fac624b1696e..6310fe0d15e1 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -65,6 +65,7 @@ in
   gnum4,
   gtk3,
   icu73,
+  icu76,
   libGL,
   libGLU,
   libevent,
@@ -313,6 +314,10 @@ buildStdenv.mkDerivation {
       rm -rf obj-x86_64-pc-linux-gnu
       patchShebangs mach build
     ''
+    # https://bugzilla.mozilla.org/show_bug.cgi?id=1927380
+    + lib.optionalString (lib.versionAtLeast version "134") ''
+      sed -i "s/icu-i18n/icu-uc &/" js/moz.configure
+    ''
     + extraPostPatch;
 
   # Ignore trivial whitespace changes in patches, this fixes compatibility of
@@ -455,8 +460,7 @@ buildStdenv.mkDerivation {
       "--with-distribution-id=org.nixos"
       "--with-libclang-path=${lib.getLib llvmPackagesBuildBuild.libclang}/lib"
       "--with-system-ffi"
-      # Firefox 136 fails to link with our icu76.1
-      (lib.optionalString (lib.versionOlder version "136") "--with-system-icu")
+      "--with-system-icu"
       "--with-system-jpeg"
       "--with-system-libevent"
       "--with-system-libvpx"
@@ -552,10 +556,8 @@ buildStdenv.mkDerivation {
       zip
       zlib
     ]
-    ++ lib.optionals (lib.versionOlder version "136") [
-      icu73
-      libpng
-    ]
+    ++ [ (if (lib.versionAtLeast version "138") then icu76 else icu73) ]
+    ++ lib.optionals (lib.versionOlder version "136") [ libpng ]
     ++ [
       (
         if (lib.versionAtLeast version "116") then nss_latest else nss_esr # 3.90
