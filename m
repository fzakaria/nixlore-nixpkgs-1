From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] galculator: migrate to by-name
Date: Wed, 25 Sep 2024 21:19:23 +0000
Message-ID: <344531.patch.a06a1a61a1db@nixpkgs.nixlore.dev>
In-Reply-To: <344531@nixpkgs.nixlore.dev>
References: <344531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344531/commits/a06a1a61a1db22bd168e90226414cc35c4bcd0d9
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/galculator/default.nix | 49 -------------------
 pkgs/by-name/ga/galculator/package.nix        | 49 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 49 insertions(+), 53 deletions(-)
 delete mode 100644 pkgs/applications/misc/galculator/default.nix
 create mode 100644 pkgs/by-name/ga/galculator/package.nix

diff --git a/pkgs/applications/misc/galculator/default.nix b/pkgs/applications/misc/galculator/default.nix
deleted file mode 100644
index ef45224a83ce..000000000000
--- a/pkgs/applications/misc/galculator/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, fetchpatch
-, autoreconfHook, intltool
-, gtk, pkg-config, flex }:
-
-stdenv.mkDerivation rec {
-  pname = "galculator";
-  version = "2.1.4";
-
-  src = fetchFromGitHub {
-    owner = "galculator";
-    repo = "galculator";
-    rev = "v${version}";
-    sha256 = "0q0hb62f266709ncyq96bpx4a40a1i6dc5869byvd7x285sx1c2w";
-  };
-
-  patches = [
-    # Pul patch pending upstream inclusion for -fno-common toolchain support:
-    #   https://github.com/galculator/galculator/pull/45
-    (fetchpatch {
-      name = "fno-common.patch";
-      url = "https://github.com/galculator/galculator/commit/501a9e3feeb2e56889c0ff98ab6d0ab20348ccd6.patch";
-      sha256 = "08c9d2b49a1mizgk7v37dp8r96x389zc13mzv4dcy16x448lhp67";
-    })
-  ];
-
-  nativeBuildInputs = [ autoreconfHook intltool pkg-config ];
-  buildInputs = [ gtk flex ];
-
-  meta = with lib; {
-    description = "GTK 2/3 algebraic and RPN calculator";
-    longDescription = ''
-      galculator is a GTK 2 / GTK 3 based calculator. Its main features include:
-
-      - Algebraic, RPN (Reverse Polish Notation), Formula Entry and Paper modes;
-      - Basic and Scientific Modes
-      - Decimal, hexadecimal, octal and binary number base
-      - Radiant, degree and grad support
-      - User defined constants and functions
-      - A bunch of common functions
-      - Binary arithmetic of configurable bit length and signedness
-      - Quad-precision floating point arithmetic, and 112-bit binary arithmetic
-    '';
-    homepage = "http://galculator.sourceforge.net/";
-    license = licenses.gpl2Plus;
-    maintainers = [ maintainers.AndersonTorres ];
-    platforms = platforms.linux;
-    mainProgram = "galculator";
-  };
-}
diff --git a/pkgs/by-name/ga/galculator/package.nix b/pkgs/by-name/ga/galculator/package.nix
new file mode 100644
index 000000000000..115a587dd320
--- /dev/null
+++ b/pkgs/by-name/ga/galculator/package.nix
@@ -0,0 +1,49 @@
+{ lib, stdenv, fetchFromGitHub, fetchpatch
+, autoreconfHook, intltool
+, gtk3, pkg-config, flex }:
+
+stdenv.mkDerivation rec {
+  pname = "galculator";
+  version = "2.1.4";
+
+  src = fetchFromGitHub {
+    owner = "galculator";
+    repo = "galculator";
+    rev = "v${version}";
+    sha256 = "0q0hb62f266709ncyq96bpx4a40a1i6dc5869byvd7x285sx1c2w";
+  };
+
+  patches = [
+    # Pul patch pending upstream inclusion for -fno-common toolchain support:
+    #   https://github.com/galculator/galculator/pull/45
+    (fetchpatch {
+      name = "fno-common.patch";
+      url = "https://github.com/galculator/galculator/commit/501a9e3feeb2e56889c0ff98ab6d0ab20348ccd6.patch";
+      sha256 = "08c9d2b49a1mizgk7v37dp8r96x389zc13mzv4dcy16x448lhp67";
+    })
+  ];
+
+  nativeBuildInputs = [ autoreconfHook intltool pkg-config ];
+  buildInputs = [ gtk3 flex ];
+
+  meta = with lib; {
+    description = "GTK algebraic and RPN calculator";
+    longDescription = ''
+      galculator is a GTK-based calculator. Its main features include:
+
+      - Algebraic, RPN (Reverse Polish Notation), Formula Entry and Paper modes;
+      - Basic and Scientific Modes
+      - Decimal, hexadecimal, octal and binary number base
+      - Radiant, degree and grad support
+      - User defined constants and functions
+      - A bunch of common functions
+      - Binary arithmetic of configurable bit length and signedness
+      - Quad-precision floating point arithmetic, and 112-bit binary arithmetic
+    '';
+    homepage = "http://galculator.sourceforge.net/";
+    license = licenses.gpl2Plus;
+    maintainers = [ maintainers.AndersonTorres ];
+    platforms = platforms.linux;
+    mainProgram = "galculator";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9e0dffbeec0a..75e4164a5b3b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7836,10 +7836,6 @@ with pkgs;
 
   uniscribe = callPackage ../tools/text/uniscribe { };
 
-  galculator = callPackage ../applications/misc/galculator {
-    gtk = gtk3;
-  };
-
   fornalder = callPackage ../applications/version-management/fornalder { };
 
   galen = callPackage ../development/tools/galen { };
