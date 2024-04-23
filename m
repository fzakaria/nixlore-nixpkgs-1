From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flips: 0-unstable-2023-03-15 -> 0-unstable-2024-04-17
Date: Tue, 23 Apr 2024 11:25:49 +0000
Message-ID: <306263.patch.3ebaf59838f0@nixpkgs.nixlore.dev>
In-Reply-To: <306263@nixpkgs.nixlore.dev>
References: <306263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306263/commits/3ebaf59838f03c3eea5a2bd1d4a7f8e016ab9820
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add AndersonTorres as maintainer
---
 .../flips/000-use-system-libdivsufsort.patch  | 15 +++++
 pkgs/by-name/fl/flips/package.nix             | 58 ++++++++++++-------
 .../fl/flips/use-system-libdivsufsort.patch   | 15 -----
 3 files changed, 52 insertions(+), 36 deletions(-)
 create mode 100644 pkgs/by-name/fl/flips/000-use-system-libdivsufsort.patch
 delete mode 100644 pkgs/by-name/fl/flips/use-system-libdivsufsort.patch

diff --git a/pkgs/by-name/fl/flips/000-use-system-libdivsufsort.patch b/pkgs/by-name/fl/flips/000-use-system-libdivsufsort.patch
new file mode 100644
index 000000000000..d621fe3a9f40
--- /dev/null
+++ b/pkgs/by-name/fl/flips/000-use-system-libdivsufsort.patch
@@ -0,0 +1,15 @@
+diff --git a/Makefile b/Makefile
+index b3d5aeb..a5acc08 100644
+--- a/Makefile
++++ b/Makefile
+@@ -83,9 +83,7 @@ endif
+ 
+ MOREFLAGS := $(CFLAGS_$(TARGET))
+ 
+-DIVSUF := $(SRCDIR)/libdivsufsort-2.0.1
+-SOURCES += $(DIVSUF)/lib/divsufsort.c $(DIVSUF)/lib/sssort.c $(DIVSUF)/lib/trsort.c
+-MOREFLAGS += -I$(DIVSUF)/include -DHAVE_CONFIG_H -D__STDC_FORMAT_MACROS
++MOREFLAGS += -ldivsufsort
+ 
+ ifeq ($(TARGET),gtk)
+   CFLAGS_G += -fopenmp
diff --git a/pkgs/by-name/fl/flips/package.nix b/pkgs/by-name/fl/flips/package.nix
index d697a10fad62..ec5d5a369384 100644
--- a/pkgs/by-name/fl/flips/package.nix
+++ b/pkgs/by-name/fl/flips/package.nix
@@ -1,32 +1,48 @@
-{ lib, stdenv, fetchFromGitHub, gtk3, libdivsufsort, pkg-config, wrapGAppsHook3 }:
+{
+  lib,
+  fetchFromGitHub,
+  gtk3,
+  libdivsufsort,
+  pkg-config,
+  stdenv,
+  wrapGAppsHook3
+}:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "flips";
-  version = "unstable-2023-03-15";
+  version = "0-unstable-2024-04-17";
 
   src = fetchFromGitHub {
     owner = "Alcaro";
     repo = "Flips";
-    rev = "fdd5c6e34285beef5b9be759c9b91390df486c66";
-    hash = "sha256-uuHgpt7aWqiMTUILm5tAEGGeZrls3g/DdylYQgsfpTw=";
+    rev = "20b0da9ab95d23da89f821bbddedb11b8e0e6531";
+    hash = "sha256-/i/0FvZqMvG4FFIKaOtUe0A5BfG4NXjpBfLYIQOFky8=";
   };
 
-  nativeBuildInputs = [ pkg-config wrapGAppsHook3 ];
-  buildInputs = [ gtk3 libdivsufsort ];
-  patches = [ ./use-system-libdivsufsort.patch ];
-  makeFlags = [ "PREFIX=${placeholder "out"}" ];
-  buildPhase = ''
-    runHook preBuild
-    ./make.sh
-    runHook postBuild
-  '';
-
-  meta = with lib; {
-    description = "Patcher for IPS and BPS files";
+  patches = [ ./000-use-system-libdivsufsort.patch ];
+
+  nativeBuildInputs = [
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    gtk3
+    libdivsufsort
+  ];
+
+  strictDeps = true;
+
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+  ];
+
+  meta = {
     homepage = "https://github.com/Alcaro/Flips";
-    license = licenses.gpl3Plus;
-    maintainers = [ ];
-    platforms = platforms.linux;
+    description = "A patcher for IPS and BPS files";
+    license = lib.licenses.gpl3Plus;
     mainProgram = "flips";
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    platforms = lib.platforms.unix;
   };
-}
+})
diff --git a/pkgs/by-name/fl/flips/use-system-libdivsufsort.patch b/pkgs/by-name/fl/flips/use-system-libdivsufsort.patch
deleted file mode 100644
index d621fe3a9f40..000000000000
--- a/pkgs/by-name/fl/flips/use-system-libdivsufsort.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/Makefile b/Makefile
-index b3d5aeb..a5acc08 100644
---- a/Makefile
-+++ b/Makefile
-@@ -83,9 +83,7 @@ endif
- 
- MOREFLAGS := $(CFLAGS_$(TARGET))
- 
--DIVSUF := $(SRCDIR)/libdivsufsort-2.0.1
--SOURCES += $(DIVSUF)/lib/divsufsort.c $(DIVSUF)/lib/sssort.c $(DIVSUF)/lib/trsort.c
--MOREFLAGS += -I$(DIVSUF)/include -DHAVE_CONFIG_H -D__STDC_FORMAT_MACROS
-+MOREFLAGS += -ldivsufsort
- 
- ifeq ($(TARGET),gtk)
-   CFLAGS_G += -fopenmp
