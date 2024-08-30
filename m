From: "Matthieu Baechler" <matthieu@baechler-craftsmanship.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] pappl-retrofit: init at 1.0b1
Date: Fri, 30 Aug 2024 10:20:21 +0000
Message-ID: <338374.patch.5fcfd768aba2@nixpkgs.nixlore.dev>
In-Reply-To: <338374@nixpkgs.nixlore.dev>
References: <338374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338374/commits/5fcfd768aba2ef9f36ca39620e0c1d54d7d5b0ca
X-GitHub-Login: mbaechler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pappl-retrofit/cups-headers-include.patch | 23 ++++++++
 pkgs/by-name/pa/pappl-retrofit/package.nix    | 52 +++++++++++++++++++
 2 files changed, 75 insertions(+)
 create mode 100644 pkgs/by-name/pa/pappl-retrofit/cups-headers-include.patch
 create mode 100644 pkgs/by-name/pa/pappl-retrofit/package.nix

diff --git a/pkgs/by-name/pa/pappl-retrofit/cups-headers-include.patch b/pkgs/by-name/pa/pappl-retrofit/cups-headers-include.patch
new file mode 100644
index 000000000000..46391984faa0
--- /dev/null
+++ b/pkgs/by-name/pa/pappl-retrofit/cups-headers-include.patch
@@ -0,0 +1,23 @@
+From 0317fae79cef0c2ed47850183bf64116004ad3c7 Mon Sep 17 00:00:00 2001
+From: Till Kamppeter <till.kamppeter@gmail.com>
+Date: Thu, 27 Apr 2023 20:18:48 +0200
+Subject: [PATCH] pappl-retrofit-private.h: Add "#include <cups/sidechannel.h>"
+
+Seems that some other *.h file, of CUPS or PAPPL most probably,
+does not include cups/sidechannel.h any more.
+---
+ pappl-retrofit/pappl-retrofit-private.h | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/pappl-retrofit/pappl-retrofit-private.h b/pappl-retrofit/pappl-retrofit-private.h
+index 86dd010..efa8311 100644
+--- a/pappl-retrofit/pappl-retrofit-private.h
++++ b/pappl-retrofit/pappl-retrofit-private.h
+@@ -31,6 +31,7 @@
+ #include <cupsfilters/ieee1284.h>
+ #include <cups/cups.h>
+ #include <cups/dir.h>
++#include <cups/sidechannel.h>
+ #include <limits.h>
+ #include <poll.h>
+ #include <regex.h>
diff --git a/pkgs/by-name/pa/pappl-retrofit/package.nix b/pkgs/by-name/pa/pappl-retrofit/package.nix
new file mode 100644
index 000000000000..8d164d84a524
--- /dev/null
+++ b/pkgs/by-name/pa/pappl-retrofit/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  pkg-config,
+  cups,
+  libcupsfilters,
+  libppd,
+  pappl,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "pappl-retrofit";
+  version = "1.0b1";
+
+  src = fetchFromGitHub {
+    owner = "OpenPrinting";
+    repo = "pappl-retrofit";
+    rev = version;
+    hash = "sha256-B39pSTn37iVu3BxlwN/6OmyV9Kvf2KeZnvGGrNeoq1M=";
+  };
+
+  patches = [
+    ./cups-headers-include.patch
+  ];
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    cups
+    pappl
+    libcupsfilters
+    libppd
+  ];
+
+  postInstall = ''
+    rm -rf $out/var
+  '';
+
+  meta = {
+    description = "PPD/Classic CUPS driver retro-fit Printer Application Library";
+    homepage = "https://github.com/OpenPrinting/pappl-retrofit";
+    changelog = "https://github.com/OpenPrinting/pappl-retrofit/releases/tag/${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ tmarkus ];
+    platforms = lib.platforms.unix;
+  };
+}
