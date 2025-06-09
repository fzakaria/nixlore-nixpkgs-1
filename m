From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] fwknop: 2.6.10 -> 2.6.11
Date: Mon, 09 Jun 2025 01:17:52 +0000
Message-ID: <415152.patch.3356c10541dd@nixpkgs.nixlore.dev>
In-Reply-To: <415152@nixpkgs.nixlore.dev>
References: <415152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415152/commits/3356c10541ddef49d7226f512273c5fc6d57cacd
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/fwknop/default.nix | 32 ++++++--------------------
 pkgs/top-level/all-packages.nix        |  4 +---
 2 files changed, 8 insertions(+), 28 deletions(-)

diff --git a/pkgs/tools/security/fwknop/default.nix b/pkgs/tools/security/fwknop/default.nix
index daa7e274712c..86439c245e78 100644
--- a/pkgs/tools/security/fwknop/default.nix
+++ b/pkgs/tools/security/fwknop/default.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   autoreconfHook,
   libpcap,
   texinfo,
@@ -18,34 +17,17 @@
 
 stdenv.mkDerivation rec {
   pname = "fwknop";
-  version = "2.6.10";
+  version = "2.6.11";
 
   src = fetchFromGitHub {
     owner = "mrash";
-    repo = pname;
-    rev = version;
-    sha256 = "05kvqhmxj9p2y835w75f3jvhr38bb96cd58mvfd7xil9dhmhn9ra";
+    repo = "fwknop";
+    tag = version;
+    hash = "sha256-jnEBRJCt7pAmXRIBVT2OwJqT5Zr/JaRgPDqccx0W/9o=";
   };
 
-  patches = [
-    # Pull patch pending upstream inclusion for -fno-common tollchains:
-    #   https://github.com/mrash/fwknop/pull/319
-    (fetchpatch {
-      name = "fno-common.patch";
-      url = "https://github.com/mrash/fwknop/commit/a8214fd58bc46d23b64b3a55db023c7f5a5ea6af.patch";
-      sha256 = "0cp1350q66n455hpd3rdydb9anx66bcirza5gyyyy5232zgg58bi";
-    })
-
-    # Pull patch pending upstream inclusion for `autoconf-2.72` support:
-    #   https://github.com/mrash/fwknop/pull/357
-    (fetchpatch {
-      name = "autoconf-2.72.patch";
-      url = "https://github.com/mrash/fwknop/commit/bee7958532338499e35c19e75937891c8113f7de.patch";
-      hash = "sha256-lrro5dSDR0Zz9aO3bV5vFFADNJjoDR9z6P5lFYWyLW8=";
-    })
-  ];
-
   nativeBuildInputs = [ autoreconfHook ];
+
   buildInputs =
     [
       libpcap
@@ -76,10 +58,10 @@ stdenv.mkDerivation rec {
   # this'll probably be helpful until there's a NixOS module for that (feel free
   # to ping me (@primeos) if you want to help).
   preInstall = ''
-    substituteInPlace Makefile --replace\
+    substituteInPlace Makefile --replace-fail \
       "sysconfdir = /etc"\
       "sysconfdir = $out/etc"
-    substituteInPlace server/Makefile --replace\
+    substituteInPlace server/Makefile --replace-fail \
       "wknopddir = /etc/fwknop"\
       "wknopddir = $out/etc/fwknop"
   '';
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 525897a63b1e..9db42ea8005b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3012,9 +3012,7 @@ with pkgs;
 
   fstl = callPackage ../applications/graphics/fstl { };
 
-  fwknop = callPackage ../tools/security/fwknop {
-    texinfo = texinfo6_7; # Uses @setcontentsaftertitlepage, removed in 6.8.
-  };
+  fwknop = callPackage ../tools/security/fwknop { };
 
   uniscribe = callPackage ../tools/text/uniscribe { };
 
