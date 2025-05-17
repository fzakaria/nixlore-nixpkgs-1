From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] clamsmtp: drop
Date: Sat, 17 May 2025 16:34:09 +0000
Message-ID: <408043.patch.7238d0553f3f@nixpkgs.nixlore.dev>
In-Reply-To: <408043@nixpkgs.nixlore.dev>
References: <408043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408043/commits/7238d0553f3f39cfdf8c4ddc2a70a2656d55f41d
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clamsmtp/header-order.patch | 25 -------------------
 pkgs/by-name/cl/clamsmtp/package.nix        | 27 ---------------------
 pkgs/top-level/aliases.nix                  |  1 +
 3 files changed, 1 insertion(+), 52 deletions(-)
 delete mode 100644 pkgs/by-name/cl/clamsmtp/header-order.patch
 delete mode 100644 pkgs/by-name/cl/clamsmtp/package.nix

diff --git a/pkgs/by-name/cl/clamsmtp/header-order.patch b/pkgs/by-name/cl/clamsmtp/header-order.patch
deleted file mode 100644
index 102ae0a471dd..000000000000
--- a/pkgs/by-name/cl/clamsmtp/header-order.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-diff --git a/common/smtppass.c b/common/smtppass.c
-index d9be1ba..4a366f4 100644
---- a/common/smtppass.c
-+++ b/common/smtppass.c
-@@ -60,15 +60,15 @@
- 
- #include "usuals.h"
- 
--#ifdef LINUX_TRANSPARENT_PROXY
--#include <linux/netfilter_ipv4.h>
--#endif
--
- #include "compat.h"
- #include "sock_any.h"
- #include "stringx.h"
- #include "sppriv.h"
- 
-+#ifdef LINUX_TRANSPARENT_PROXY
-+#include <linux/netfilter_ipv4.h>
-+#endif
-+
- /* -----------------------------------------------------------------------
-  *  STRUCTURES
-  */
-
diff --git a/pkgs/by-name/cl/clamsmtp/package.nix b/pkgs/by-name/cl/clamsmtp/package.nix
deleted file mode 100644
index a54a48da5bc8..000000000000
--- a/pkgs/by-name/cl/clamsmtp/package.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "clamsmtp";
-  version = "1.10";
-
-  src = fetchurl {
-    url = "http://thewalter.net/stef/software/clamsmtp/${pname}-${version}.tar.gz";
-    sha256 = "0apr1pxifw6f1rbbsdrrwzs1dnhybg4hda3qqhqcw7p14r5xnbx5";
-  };
-
-  patches = [ ./header-order.patch ];
-
-  meta = with lib; {
-    description = "SMTP filter that allows to check for viruses using the ClamAV
-                   anti-virus software";
-    homepage = "http://thewalter.net/stef/software/clamsmtp/";
-    license = licenses.bsd3;
-    maintainers = [ maintainers.ekleog ];
-    mainProgram = "clamsmtpd";
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index e74c0cc4ecde..11f9de75ac5e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -432,6 +432,7 @@ mapAliases {
   cloog = throw "cloog has been removed from Nixpkgs, as it is unmaintained and obsolete"; # Added 2024-09-13
   cloog_0_18_0 = throw "cloog_0_18_0 has been removed from Nixpkgs, as it is unmaintained and obsolete"; # Added 2024-09-13
   cloogppl = throw "cloogppl has been removed from Nixpkgs, as it is unmaintained and obsolete"; # Added 2024-09-13
+  clamsmtp = throw "'clamsmtp' has been removed as it is unmaintained and broken"; # Added 2025-05-17
   clang-sierraHack = throw "clang-sierraHack has been removed because it solves a problem that no longer seems to exist. Hey, what were you even doing with that thing anyway?"; # Added 2024-10-05
   clang-sierraHack-stdenv = clang-sierraHack; # Added 2024-10-05
   inherit (libsForQt5.mauiPackages) clip; # added 2022-05-17
