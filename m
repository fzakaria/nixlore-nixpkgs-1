From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] siproxd: drop
Date: Sun, 18 May 2025 12:36:46 +0000
Message-ID: <408370.patch.e4e19884b1c0@nixpkgs.nixlore.dev>
In-Reply-To: <408370@nixpkgs.nixlore.dev>
References: <408370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408370/commits/e4e19884b1c00b6d462c8c8d12b96f5bdf44314e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has seen only minimal maintenance and is incompatible with
libosip 5.x.

(cherry picked from commit ae963ba3772852ab9779736ac767433f28daa07f)
---
 pkgs/by-name/si/siproxd/cheaders.patch | 14 -----------
 pkgs/by-name/si/siproxd/package.nix    | 33 --------------------------
 pkgs/top-level/aliases.nix             |  1 +
 3 files changed, 1 insertion(+), 47 deletions(-)
 delete mode 100644 pkgs/by-name/si/siproxd/cheaders.patch
 delete mode 100644 pkgs/by-name/si/siproxd/package.nix

diff --git a/pkgs/by-name/si/siproxd/cheaders.patch b/pkgs/by-name/si/siproxd/cheaders.patch
deleted file mode 100644
index 69a3e3287371..000000000000
--- a/pkgs/by-name/si/siproxd/cheaders.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/src/dejitter.c b/src/dejitter.c
-index 1904ab3..cb3624d 100644
---- a/src/dejitter.c
-+++ b/src/dejitter.c
-@@ -22,6 +22,8 @@
-
- #include <errno.h>
-
-+#include <string.h>
-+#include <sys/time.h>
- #include <unistd.h>
- #include <sys/types.h>
- #include <sys/socket.h>
- #include <netinet/in.h>
diff --git a/pkgs/by-name/si/siproxd/package.nix b/pkgs/by-name/si/siproxd/package.nix
deleted file mode 100644
index 45e3ce71eee2..000000000000
--- a/pkgs/by-name/si/siproxd/package.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  libosip,
-  sqlite,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "siproxd";
-  version = "0.8.3";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/siproxd/siproxd-${version}.tar.gz";
-    sha256 = "0dkpl3myxz3gvj2n2qpqrd19dip9il0vf7qybdvn5wgznrmplvcs";
-  };
-
-  patches = [ ./cheaders.patch ];
-
-  buildInputs = [
-    libosip
-    sqlite
-  ];
-
-  meta = {
-    homepage = "http://siproxd.sourceforge.net/";
-    description = "Masquerading SIP Proxy Server";
-    mainProgram = "siproxd";
-    maintainers = [ ];
-    platforms = with lib.platforms; linux;
-    license = lib.licenses.gpl2Plus;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 16d7546d9756..592a3ca4a1d7 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1698,6 +1698,7 @@ mapAliases {
   signal-desktop-source = lib.warnOnInstantiate "'signal-desktop-source' is now exposed at 'signal-desktop'." signal-desktop; # Added 2025-04-16
   silc_server = throw "'silc_server' has been removed because it is unmaintained"; # Added 2025-05-12
   silc_client = throw "'silc_client' has been removed because it is unmaintained"; # Added 2025-05-12
+  siproxd = throw "'siproxd' has been as it was unmaintained and incompatible with newer libosip versions"; # Added 2025-05-18
   sheesy-cli = throw "'sheesy-cli' has been removed due to lack of upstream maintenance"; # Added 2025-01-26
   shout = nodePackages.shout; # Added unknown; moved 2024-10-19
   sky = throw "'sky' has been removed because its upstream website disappeared"; # Added 2024-07-21
