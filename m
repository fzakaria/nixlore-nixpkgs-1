From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] util-linux: fix FreeBSD build
Date: Wed, 20 Nov 2024 05:07:39 +0000
Message-ID: <357471.patch.2a2670af0a62@nixpkgs.nixlore.dev>
In-Reply-To: <357471@nixpkgs.nixlore.dev>
References: <357471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357471/commits/2a2670af0a628ddd91f8a80d217f4b33e2490605
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- disable some feature flags
- a needed header is included guarded by __APPLE__. Change it for the
  FreeBSD build.
- the explicit definition of _POSIX_C_SOURCE and _XOPEN_SOURCE to
  rather old versions in-source masks some needed declarations. Remove
  them.
---
 pkgs/by-name/ut/util-linux/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ut/util-linux/package.nix b/pkgs/by-name/ut/util-linux/package.nix
index 6afae4dcc963..83c0789a15ea 100644
--- a/pkgs/by-name/ut/util-linux/package.nix
+++ b/pkgs/by-name/ut/util-linux/package.nix
@@ -53,6 +53,9 @@ stdenv.mkDerivation rec {
   '' + lib.optionalString shadowSupport ''
     substituteInPlace include/pathnames.h \
       --replace "/bin/login" "${shadow}/bin/login"
+  '' + lib.optionalString stdenv.hostPlatform.isFreeBSD ''
+    substituteInPlace lib/c_strtod.c --replace-fail __APPLE__ __FreeBSD__
+    sed -E -i -e '/_POSIX_C_SOURCE/d' -e '/_XOPEN_SOURCE/d' misc-utils/hardlink.c
   '';
 
   # !!! It would be better to obtain the path to the mount helpers
@@ -75,6 +78,12 @@ stdenv.mkDerivation rec {
     "SYSCONFSTATICDIR=${placeholder "lib"}/lib"
   ] ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform)
        "scanf_cv_type_modifier=ms"
+  ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
+    # These features are all disabled in the freebsd-ports distribution
+    "--disable-nls"
+    "--disable-ipcrm"
+    "--disable-ipcs"
+  ]
   ;
 
   makeFlags = [
