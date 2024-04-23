From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] flips: migrate to by-name
Date: Tue, 23 Apr 2024 11:25:48 +0000
Message-ID: <306263.patch.ed0660c7ffbb@nixpkgs.nixlore.dev>
In-Reply-To: <306263@nixpkgs.nixlore.dev>
References: <306263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306263/commits/ed0660c7ffbb6879a000c606ea9fa9ede2d3bd49
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flips/package.nix             | 32 +++++++++++++++++++
 .../fl/flips/use-system-libdivsufsort.patch   | 15 +++++++++
 pkgs/tools/compression/flips/default.nix      | 32 -------------------
 .../flips/use-system-libdivsufsort.patch      | 15 ---------
 pkgs/top-level/all-packages.nix               |  2 --
 5 files changed, 47 insertions(+), 49 deletions(-)
 create mode 100644 pkgs/by-name/fl/flips/package.nix
 create mode 100644 pkgs/by-name/fl/flips/use-system-libdivsufsort.patch
 delete mode 100644 pkgs/tools/compression/flips/default.nix
 delete mode 100644 pkgs/tools/compression/flips/use-system-libdivsufsort.patch

diff --git a/pkgs/by-name/fl/flips/package.nix b/pkgs/by-name/fl/flips/package.nix
new file mode 100644
index 000000000000..d697a10fad62
--- /dev/null
+++ b/pkgs/by-name/fl/flips/package.nix
@@ -0,0 +1,32 @@
+{ lib, stdenv, fetchFromGitHub, gtk3, libdivsufsort, pkg-config, wrapGAppsHook3 }:
+
+stdenv.mkDerivation {
+  pname = "flips";
+  version = "unstable-2023-03-15";
+
+  src = fetchFromGitHub {
+    owner = "Alcaro";
+    repo = "Flips";
+    rev = "fdd5c6e34285beef5b9be759c9b91390df486c66";
+    hash = "sha256-uuHgpt7aWqiMTUILm5tAEGGeZrls3g/DdylYQgsfpTw=";
+  };
+
+  nativeBuildInputs = [ pkg-config wrapGAppsHook3 ];
+  buildInputs = [ gtk3 libdivsufsort ];
+  patches = [ ./use-system-libdivsufsort.patch ];
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+  buildPhase = ''
+    runHook preBuild
+    ./make.sh
+    runHook postBuild
+  '';
+
+  meta = with lib; {
+    description = "Patcher for IPS and BPS files";
+    homepage = "https://github.com/Alcaro/Flips";
+    license = licenses.gpl3Plus;
+    maintainers = [ ];
+    platforms = platforms.linux;
+    mainProgram = "flips";
+  };
+}
diff --git a/pkgs/by-name/fl/flips/use-system-libdivsufsort.patch b/pkgs/by-name/fl/flips/use-system-libdivsufsort.patch
new file mode 100644
index 000000000000..d621fe3a9f40
--- /dev/null
+++ b/pkgs/by-name/fl/flips/use-system-libdivsufsort.patch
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
diff --git a/pkgs/tools/compression/flips/default.nix b/pkgs/tools/compression/flips/default.nix
deleted file mode 100644
index d697a10fad62..000000000000
--- a/pkgs/tools/compression/flips/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, gtk3, libdivsufsort, pkg-config, wrapGAppsHook3 }:
-
-stdenv.mkDerivation {
-  pname = "flips";
-  version = "unstable-2023-03-15";
-
-  src = fetchFromGitHub {
-    owner = "Alcaro";
-    repo = "Flips";
-    rev = "fdd5c6e34285beef5b9be759c9b91390df486c66";
-    hash = "sha256-uuHgpt7aWqiMTUILm5tAEGGeZrls3g/DdylYQgsfpTw=";
-  };
-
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
-    homepage = "https://github.com/Alcaro/Flips";
-    license = licenses.gpl3Plus;
-    maintainers = [ ];
-    platforms = platforms.linux;
-    mainProgram = "flips";
-  };
-}
diff --git a/pkgs/tools/compression/flips/use-system-libdivsufsort.patch b/pkgs/tools/compression/flips/use-system-libdivsufsort.patch
deleted file mode 100644
index d621fe3a9f40..000000000000
--- a/pkgs/tools/compression/flips/use-system-libdivsufsort.patch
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
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 36cdab06d6dc..a9d2a053dc28 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7998,8 +7998,6 @@ with pkgs;
 
   flip-link = callPackage ../development/tools/flip-link { };
 
-  flips = callPackage ../tools/compression/flips { };
-
   flowblade = callPackage ../applications/video/flowblade { };
 
   fontforge = lowPrio (callPackage ../tools/misc/fontforge {
