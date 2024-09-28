From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] eflite: move to by-name; nixfmt
Date: Sat, 28 Sep 2024 02:34:31 +0000
Message-ID: <344991.patch.fbb0836d267e@nixpkgs.nixlore.dev>
In-Reply-To: <344991@nixpkgs.nixlore.dev>
References: <344991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344991/commits/fbb0836d267ea706a2f26c5aa3e4546bab93ddb2
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/eflite/default.nix  | 52 -----------------
 pkgs/applications/audio/eflite/format.patch | 11 ----
 pkgs/by-name/ef/eflite/format.patch         | 11 ++++
 pkgs/by-name/ef/eflite/package.nix          | 63 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 -
 5 files changed, 74 insertions(+), 65 deletions(-)
 delete mode 100644 pkgs/applications/audio/eflite/default.nix
 delete mode 100644 pkgs/applications/audio/eflite/format.patch
 create mode 100644 pkgs/by-name/ef/eflite/format.patch
 create mode 100644 pkgs/by-name/ef/eflite/package.nix

diff --git a/pkgs/applications/audio/eflite/default.nix b/pkgs/applications/audio/eflite/default.nix
deleted file mode 100644
index 4808f9488269..000000000000
--- a/pkgs/applications/audio/eflite/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{ lib, stdenv, fetchurl, fetchpatch, flite, alsa-lib, debug ? false }:
-
-stdenv.mkDerivation rec {
-  pname = "eflite";
-  version = "0.4.1";
-
-  src = fetchurl {
-    url = "https://sourceforge.net/projects/eflite/files/eflite/${version}/${pname}-${version}.tar.gz";
-    sha256 = "088p9w816s02s64grfs28gai3lnibzdjb9d1jwxzr8smbs2qbbci";
-  };
-
-  buildInputs = [ flite alsa-lib ];
-
-  configureFlags = [
-    "flite_dir=${flite}"
-    "--with-audio=alsa"
-    "--with-vox=cmu_us_kal16"
-  ];
-
-  patches = [
-    (fetchpatch {
-      url = "https://sources.debian.org/data/main/e/eflite/0.4.1-8/debian/patches/cvs-update";
-      sha256 = "0r631vzmky7b7qyhm152557y4fr0xqrpi3y4w66fcn6p4rj03j05";
-    })
-    (fetchpatch {
-      url = "https://sources.debian.org/data/main/e/eflite/0.4.1-8/debian/patches/buf-overflow";
-      sha256 = "071qk133kb7n7bq6kxgh3p9bba6hcl1ixsn4lx8vp8klijgrvkmx";
-    })
-    (fetchpatch {
-      url = "https://sources.debian.org/data/main/e/eflite/0.4.1-8/debian/patches/link";
-      sha256 = "0p833dp4pdsya72bwh3syvkq85927pm6snxvx13lvcppisbhj0fc";
-    })
-    ./format.patch
-  ];
-
-  CFLAGS = lib.optionalString debug " -DDEBUG=2";
-
-  meta = {
-    homepage = "https://eflite.sourceforge.net";
-    description = "Speech server for screen readers";
-    longDescription = ''
-      EFlite is a speech server for Emacspeak and other screen
-      readers that allows them to interface with Festival Lite,
-      a free text-to-speech engine developed at the CMU Speech
-      Center as an off-shoot of Festival.
-    '';
-    license = lib.licenses.gpl2;
-    platforms = lib.platforms.linux;
-    maintainers = [ ];
-    mainProgram = "eflite";
-  };
-}
diff --git a/pkgs/applications/audio/eflite/format.patch b/pkgs/applications/audio/eflite/format.patch
deleted file mode 100644
index d1a81aac4801..000000000000
--- a/pkgs/applications/audio/eflite/format.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- eflite-0.4.1.orig/es.c	2017-03-02 14:38:36.009731423 +0100
-+++ eflite-0.4.1/es.c	2017-03-02 14:39:06.285894934 +0100
-@@ -449,7 +449,7 @@
-   fclose(fp);
-   if (flags & LOG_STDERR)
-   {
--    fprintf(stderr, buf);
-+    fprintf(stderr, "%s", buf);
-     fprintf(stderr, "\n");
-   }
- #endif
diff --git a/pkgs/by-name/ef/eflite/format.patch b/pkgs/by-name/ef/eflite/format.patch
new file mode 100644
index 000000000000..d1a81aac4801
--- /dev/null
+++ b/pkgs/by-name/ef/eflite/format.patch
@@ -0,0 +1,11 @@
+--- eflite-0.4.1.orig/es.c	2017-03-02 14:38:36.009731423 +0100
++++ eflite-0.4.1/es.c	2017-03-02 14:39:06.285894934 +0100
+@@ -449,7 +449,7 @@
+   fclose(fp);
+   if (flags & LOG_STDERR)
+   {
+-    fprintf(stderr, buf);
++    fprintf(stderr, "%s", buf);
+     fprintf(stderr, "\n");
+   }
+ #endif
diff --git a/pkgs/by-name/ef/eflite/package.nix b/pkgs/by-name/ef/eflite/package.nix
new file mode 100644
index 000000000000..7624c2729fcf
--- /dev/null
+++ b/pkgs/by-name/ef/eflite/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchpatch,
+  flite,
+  alsa-lib,
+  debug ? false,
+}:
+
+stdenv.mkDerivation (finalAttrs:{
+  pname = "eflite";
+  version = "0.4.1";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/eflite/eflite/${finalAttrs.version}/eflite-${finalAttrs.version}.tar.gz";
+    hash = "sha256-ka2FhV5Vo/w7l6GlJdtf0dIR1UNCu/yI0QJoExBPFyE=";
+  };
+
+  buildInputs = [
+    flite
+    alsa-lib
+  ];
+
+  configureFlags = [
+    "flite_dir=${flite}"
+    "--with-audio=alsa"
+    "--with-vox=cmu_us_kal16"
+  ];
+
+  patches = [
+    (fetchpatch {
+      url = "https://sources.debian.org/data/main/e/eflite/0.4.1-8/debian/patches/cvs-update";
+      sha256 = "0r631vzmky7b7qyhm152557y4fr0xqrpi3y4w66fcn6p4rj03j05";
+    })
+    (fetchpatch {
+      url = "https://sources.debian.org/data/main/e/eflite/0.4.1-8/debian/patches/buf-overflow";
+      sha256 = "071qk133kb7n7bq6kxgh3p9bba6hcl1ixsn4lx8vp8klijgrvkmx";
+    })
+    (fetchpatch {
+      url = "https://sources.debian.org/data/main/e/eflite/0.4.1-8/debian/patches/link";
+      sha256 = "0p833dp4pdsya72bwh3syvkq85927pm6snxvx13lvcppisbhj0fc";
+    })
+    ./format.patch
+  ];
+
+  CFLAGS = lib.optionalString debug " -DDEBUG=2";
+
+  meta = {
+    homepage = "https://eflite.sourceforge.net";
+    description = "Speech server for screen readers";
+    longDescription = ''
+      EFlite is a speech server for Emacspeak and other screen
+      readers that allows them to interface with Festival Lite,
+      a free text-to-speech engine developed at the CMU Speech
+      Center as an off-shoot of Festival.
+    '';
+    license = lib.licenses.gpl2;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ ];
+    mainProgram = "eflite";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 05c5985bd5c9..a2bc2fc6aa3c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7177,8 +7177,6 @@ with pkgs;
 
   eff = callPackage ../development/interpreters/eff { };
 
-  eflite = callPackage ../applications/audio/eflite { };
-
   eid-mw = callPackage ../tools/security/eid-mw {
     autoreconfHook = buildPackages.autoreconfHook269;
   };
