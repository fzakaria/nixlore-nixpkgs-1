From: "Kimmo Suominen" <kimmo@suominen.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvi: Apply Debian patches, enable wide chars
Date: Sat, 24 May 2025 21:12:27 +0000
Message-ID: <410629.patch.f16fbc7b2980@nixpkgs.nixlore.dev>
In-Reply-To: <410629@nixpkgs.nixlore.dev>
References: <410629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410629/commits/f16fbc7b29809c24f16154160d6e71f1a52385e0
X-GitHub-Login: suominen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nv/nvi/package.nix | 63 +++++++++++++++++++++++----------
 1 file changed, 45 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/nv/nvi/package.nix b/pkgs/by-name/nv/nvi/package.nix
index d8c3fe35c95f..397f46e2a290 100644
--- a/pkgs/by-name/nv/nvi/package.nix
+++ b/pkgs/by-name/nv/nvi/package.nix
@@ -2,48 +2,75 @@
   lib,
   stdenv,
   fetchurl,
-  fetchpatch,
+  fetchzip,
   ncurses,
   db,
 }:
 
-stdenv.mkDerivation rec {
+let
   pname = "nvi";
   version = "1.81.6";
+  deb_version = "23";
+
+  base_url = "mirror://debian/pool/main/n/${pname}/${pname}_${version}";
+
+  debian-extras = fetchzip {
+    url = "${base_url}-${deb_version}.debian.tar.xz";
+    hash = "sha256-dR7vZtCV5PjUDlNTWxubxH7eucizkPRaMlyNdziud84=";
+  };
+in
+stdenv.mkDerivation rec {
+  inherit pname;
+  inherit version;
 
   src = fetchurl {
-    url = "https://deb.debian.org/debian/pool/main/n/nvi/nvi_${version}.orig.tar.gz";
+    url = "${base_url}.orig.tar.gz";
     sha256 = "13cp9iz017bk6ryi05jn7drbv7a5dyr201zqd3r4r8srj644ihwb";
   };
 
-  patches = [
-    # Fix runtime error with modern versions of db.
-    (fetchpatch {
-      url = "https://src.fedoraproject.org/rpms/nvi/raw/f33/f/nvi-03-db4.patch";
-      sha256 = "1vpnly3dcldwl8gwl0jrh5yh0vhgbdhsh6xn7lnwhrawlvk6d55y";
-    })
-
-    # Fix build with Glibc.
-    (fetchpatch {
-      url = "https://src.fedoraproject.org/rpms/nvi/raw/f33/f/nvi-20-glibc_has_grantpt.patch";
-      sha256 = "1ypqj263wh53m5rgiag5c4gy1rksj2waginny1lcj34n72p2dsml";
-    })
-  ];
-
   buildInputs = [
     ncurses
     db
   ];
 
+  # Debian maintains lots of patches for nvi. Let's include all of them.
+  prePatch = ''
+    patches="$patches $(cat ${debian-extras}/patches/series | sed 's|^|${debian-extras}/patches/|')"
+  '';
+
   preConfigure = ''
     cd build.unix
+    # mkdir -p /var/tmp/vi.recover
   '';
   configureScript = "../dist/configure";
-  configureFlags = [ "vi_cv_path_preserve=/tmp" ];
+  configureFlags = [
+    # ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
+    # Commented out entries without other comments are commented out due to
+    # request by @tnias in PR #410629 due to no difference when examined with
+    # diffoscope.
+    #
+    # Keeping as comments to make tracking Debian easier.
+    # ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
+    # "--disable-curses"
+    # "--disable-shared"
+    # "--enable-static"
+    "--enable-widechar"
+    # "--disable-threads"
+    # "--without-x"
+    # "--with-gnu-ld=yes"
+    # XXX: TODO: Integrate with a sendmail facility for recover file notifications
+    # "ac_cv_path_vi_cv_path_sendmail=sendmail"
+    # XXX: TODO: This should auto-detect /var/tmp/vi.recover instead
+    "vi_cv_path_preserve=/var/tmp"
+    # Let autoconf select shell from stdenv
+    # "vi_cv_path_shell=/bin/sh"
+    # "vi_cv_revoke=no"
+  ];
 
   meta = with lib; {
     description = "Berkeley Vi Editor";
     license = licenses.free;
+    maintainers = with maintainers; [ suominen ];
     platforms = platforms.unix;
     broken = stdenv.hostPlatform.isDarwin; # never built on Hydra https://hydra.nixos.org/job/nixpkgs/trunk/nvi.x86_64-darwin
   };
