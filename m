From: "Alexei Robyn" <shados@shados.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dante: 1.4.3 -> 1.4.4
Date: Tue, 17 Dec 2024 21:02:45 +0000
Message-ID: <365992.patch.f35209aa1fb0@nixpkgs.nixlore.dev>
In-Reply-To: <365992@nixpkgs.nixlore.dev>
References: <365992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365992/commits/f35209aa1fb0999f60e436d18e104afc18d9e1b4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit eb6df4eaed8aff16888f028f7b63166f91cb3702)
---
 pkgs/by-name/da/dante/clang-osint-m4.patch    |  19 +-
 .../dante/dante-1.4.3-miniupnpc-2.2.8.patch   | 176 ------------------
 pkgs/by-name/da/dante/package.nix             |   6 +-
 3 files changed, 8 insertions(+), 193 deletions(-)
 delete mode 100644 pkgs/by-name/da/dante/dante-1.4.3-miniupnpc-2.2.8.patch

diff --git a/pkgs/by-name/da/dante/clang-osint-m4.patch b/pkgs/by-name/da/dante/clang-osint-m4.patch
index 65281e22ea0e..77c5f689cdb1 100644
--- a/pkgs/by-name/da/dante/clang-osint-m4.patch
+++ b/pkgs/by-name/da/dante/clang-osint-m4.patch
@@ -1,6 +1,6 @@
 diff -ur a/osdep.m4 b/osdep.m4
---- a/osdep.m4	2017-01-18 09:11:20.000000000 -0500
-+++ b/osdep.m4	2023-10-21 12:43:59.464797030 -0400
+--- a/osdep.m4	2024-11-20 08:07:22.000000000 +1100
++++ b/osdep.m4	2024-12-16 20:39:15.424935602 +1100
 @@ -381,6 +381,7 @@
  unset have_sa_len
  AC_MSG_CHECKING([for sa_len in sockaddr])
@@ -9,22 +9,15 @@ diff -ur a/osdep.m4 b/osdep.m4
  #include <sys/types.h>
  #include <sys/socket.h>
  ], [struct sockaddr sa;
-@@ -397,12 +398,13 @@
+@@ -397,6 +398,7 @@
     unset sa_len_type_found
     for type in uint8_t "unsigned char"; do
         AC_TRY_COMPILE([
 +#include <stdint.h>
  #include <sys/types.h>
- #include <sys/socket.h>], [
- struct sockaddr sa;
- $type *sa_len_ptr;
- sa_len_ptr = &sa.sa_len;
--sa_len_ptr++; /* use to avoid warning/error */],
-+(*sa_len_ptr)++; /* use to avoid warning/error */],
-        [AC_DEFINE_UNQUOTED(sa_len_type, [$type], [sa_len type])
-         sa_len_type_found=t
-         break])
-@@ -636,6 +638,7 @@
+ #include <sys/socket.h>
+ #include <stdio.h>], [
+@@ -640,6 +642,7 @@
  		in_port_t, in_addr_t],
  		, ,
  [
diff --git a/pkgs/by-name/da/dante/dante-1.4.3-miniupnpc-2.2.8.patch b/pkgs/by-name/da/dante/dante-1.4.3-miniupnpc-2.2.8.patch
deleted file mode 100644
index 6f55c141acd5..000000000000
--- a/pkgs/by-name/da/dante/dante-1.4.3-miniupnpc-2.2.8.patch
+++ /dev/null
@@ -1,176 +0,0 @@
-diff --git a/include/autoconf.h.in b/include/autoconf.h.in
-index bab2fcfa6c...22bc9202ca 100644
---- a/include/autoconf.h.in
-+++ b/include/autoconf.h.in
-@@ -797,6 +797,9 @@
- /* UPNP support library 1.7 */
- #undef HAVE_LIBMINIUPNP17
- 
-+/* UPNP support library 2.2.8 */
-+#undef HAVE_LIBMINIUPNP228
-+
- /* Define to 1 if you have the `prldap60' library (-lprldap60). */
- #undef HAVE_LIBPRLDAP60
- 
-diff --git a/include/common.h b/include/common.h
-index 137f5ec51f...2c24759b52 100755
---- a/include/common.h
-+++ b/include/common.h
-@@ -1404,8 +1404,14 @@
- /* return codes from UPNP_GetValidIGD(). */
- #define UPNP_NO_IGD           (0)
- #define UPNP_CONNECTED_IGD    (1)
-+#if HAVE_LIBMINIUPNP228
-+#define UPNP_RESERVED_IGD     (2)
-+#define UPNP_DISCONNECTED_IGD (3)
-+#define UPNP_UNKNOWN_DEVICE   (4)
-+#else /* !HAVE_LIBMINIUPNP_228 */
- #define UPNP_DISCONNECTED_IGD (2)
- #define UPNP_UNKNOWN_DEVICE   (3)
-+#endif /* !HAVE_LIBMINIUPNP_228 */
- 
- #define UPNP_SUCCESS          (1)
- #define UPNP_FAILURE          (2)
-diff --git a/lib/upnp.c b/lib/upnp.c
-index d9535ca03c...dc99d53c06 100644
---- a/lib/upnp.c
-+++ b/lib/upnp.c
-@@ -154,7 +154,7 @@
-                            addrstring,
-                            NULL,
-                            0
--#if HAVE_LIBMINIUPNP17
-+#if HAVE_LIBMINIUPNP17 || HAVE_LIBMINIUPNP228
-                           ,0,
- 
- #if MINIUPNPC_API_VERSION >= 14
-@@ -162,7 +162,7 @@
- #endif /* MINIUPNPC_API_VERSION >= 14 */
- 
-                           &rc
--#endif /* HAVE_LIBMINIUPNP17 */
-+#endif /* HAVE_LIBMINIUPNP17 || HAVE_LIBMINIUPNP228 */
-                          );
- 
- #if SOCKS_CLIENT && SOCKSLIBRARY_DYNAMIC
-@@ -208,7 +208,12 @@
-          socks_autoadd_directroute(&commands, &protocols, &saddr, &smask);
-       }
- 
-+#if HAVE_LIBMINIUPNP228
-+      devtype = UPNP_GetValidIGD(dev, &url, &data, myaddr, sizeof(myaddr),
-+                                 NULL, 0);
-+#else /* !HAVE_LIBMINIUPNP228 */
-       devtype = UPNP_GetValidIGD(dev, &url, &data, myaddr, sizeof(myaddr));
-+#endif /* !HAVE_LIBMINIUPNP228 */
-       switch (devtype) {
-          case UPNP_NO_IGD:
-             snprintf(emsg, emsglen, "no UPNP IGD discovered on local network");
-@@ -226,9 +231,10 @@
-             rc = 0;
-             break;
- 
--         case UPNP_DISCONNECTED_IGD:
-+#if HAVE_LIBMINIUPNP228
-+         case UPNP_RESERVED_IGD:
-             snprintf(emsg, emsglen,
--                    "UPNP IGD discovered at url %s, but it is not connected",
-+                    "UPNP IGD discovered at url %s, but its IP is reserved",
-                     str2vis(url.controlURL,
-                            strlen(url.controlURL),
-                             vbuf,
-@@ -236,6 +242,18 @@
- 
-             swarnx("%s: %s", function, emsg);
-             rc = -1;
-+#endif /* HAVE_LIBMINIUPNP228 */
-+
-+         case UPNP_DISCONNECTED_IGD:
-+            snprintf(emsg, emsglen,
-+                    "UPNP IGD discovered at url %s, but it is not connected",
-+                    str2vis(url.controlURL,
-+                           strlen(url.controlURL),
-+                            vbuf,
-+                            sizeof(vbuf)));
-+
-+            swarnx("%s: %s", function, emsg);
-+            rc = -1;
-             break;
- 
-          case UPNP_UNKNOWN_DEVICE:
-@@ -273,12 +291,12 @@
- #if HAVE_LIBMINIUPNP13
-       STRCPY_ASSERTLEN(gw->state.data.upnp.servicetype, data.servicetype);
- 
--#elif HAVE_LIBMINIUPNP14 || HAVE_LIBMINIUPNP17
-+#elif HAVE_LIBMINIUPNP14 || HAVE_LIBMINIUPNP17 || HAVE_LIBMINIUPNP228
-       STRCPY_ASSERTLEN(gw->state.data.upnp.servicetype, data.CIF.servicetype);
- 
- #else
- #  error "unexpected miniupnp version"
--#endif /* HAVE_LIBMINIUPNP17 */
-+#endif /* HAVE_LIBMINIUPNP14 || HAVE_LIBMINIUPNP17 || HAVE_LIBMINIUPNP228 */
- 
-       slog(LOG_NEGOTIATE, "%s: inited ok.  controlurl: %s, servicetype: %s",
-            function,
-@@ -756,9 +774,9 @@
-                                        buf,
-                                        protocol,
-                                        NULL
--#if HAVE_LIBMINIUPNP17
-+#if HAVE_LIBMINIUPNP17 || HAVE_LIBMINIUPNP228
-                                        ,0
--#endif /* HAVE_LIBMINIUPNP17 */
-+#endif /* HAVE_LIBMINIUPNP17 || HAVE_LIBMINIUPNP228 */
-                                        )) != UPNPCOMMAND_SUCCESS) {
-                snprintf(emsg, emsglen,
-                        "UPNP_AddPortMapping() failed: %s", strupnperror(rc));
-diff --git a/miniupnpc.m4 b/miniupnpc.m4
-index 85086d4917...ebb8875763 100644
---- a/miniupnpc.m4
-+++ b/miniupnpc.m4
-@@ -20,7 +20,7 @@
- 	LIBS=$oLIBS
-     fi
-     if test x"${have_libminiupnp}" = xt; then
--        AC_MSG_CHECKING([for miniupnpc version >= 1.7])
-+        AC_MSG_CHECKING([for miniupnpc version >= 2.2.8])
- 	AC_TRY_COMPILE([
-             #include <stdio.h>
-             #include <miniupnpc/miniupnpc.h>
-@@ -30,12 +30,34 @@
-             #ifndef MINIUPNPC_API_VERSION
- 	    #error "no api version define"
-             #else
--            # if MINIUPNPC_API_VERSION < 8
-+            # if MINIUPNPC_API_VERSION < 18
-             #error "api version too low"
-             # endif
-             #endif],
-          [AC_MSG_RESULT(yes)
-           AC_DEFINE(HAVE_LIBMINIUPNP, 1, [UPNP support library])
-+          AC_DEFINE(HAVE_LIBMINIUPNP228, 1, [UPNP support library 2.2.8])
-+          unset no_upnp
-+	  SOCKDDEPS="${SOCKDDEPS}${SOCKDDEPS:+ }$UPNPLIB"
-+	  DLIBDEPS="${DLIBDEPS}${DLIBDEPS:+ }$UPNPLIB"],
-+         [AC_MSG_RESULT(no)])
-+
-+        AC_MSG_CHECKING([for miniupnpc version >= 1.7])
-+	AC_TRY_COMPILE([
-+            #include <stdio.h>
-+            #include <miniupnpc/miniupnpc.h>
-+            #include <miniupnpc/upnpcommands.h>
-+            #include <miniupnpc/upnperrors.h>], [
-+
-+            #ifndef MINIUPNPC_API_VERSION
-+	    #error "no api version define"
-+            #else
-+            # if MINIUPNPC_API_VERSION < 8 || MINIUPNPC_API_VERSION > 17
-+            #error "api version too low or high"
-+            # endif
-+            #endif],
-+         [AC_MSG_RESULT(yes)
-+          AC_DEFINE(HAVE_LIBMINIUPNP, 1, [UPNP support library])
-           AC_DEFINE(HAVE_LIBMINIUPNP17, 1, [UPNP support library 1.7])
-           unset no_upnp
- 	  SOCKDDEPS="${SOCKDDEPS}${SOCKDDEPS:+ }$UPNPLIB"
diff --git a/pkgs/by-name/da/dante/package.nix b/pkgs/by-name/da/dante/package.nix
index d772741b093f..85524a14af6c 100644
--- a/pkgs/by-name/da/dante/package.nix
+++ b/pkgs/by-name/da/dante/package.nix
@@ -17,11 +17,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "dante";
-  version = "1.4.3";
+  version = "1.4.4";
 
   src = fetchurl {
     url = "https://www.inet.no/dante/files/${pname}-${version}.tar.gz";
-    sha256 = "0pbahkj43rx7rmv2x40mf5p3g3x9d6i2sz7pzglarf54w5ghd2j1";
+    sha256 = "sha256-GXPHcy8fnwpMDM8sHORix8JQYLJWQ+qQ+bmPU6gT+uw=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
@@ -46,8 +46,6 @@ stdenv.mkDerivation rec {
       # Fixes several issues with `osint.m4` that causes incorrect check failures when using newer
       # versions of clang: missing `stdint.h` for `uint8_t` and unused `sa_len_ptr`.
       ./clang-osint-m4.patch
-      # Fixes build with miniupnpc 2.2.8.
-      ./dante-1.4.3-miniupnpc-2.2.8.patch
     ]
     ++ lib.optionals remove_getaddrinfo_checks [
       (fetchpatch {
