From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] xbindkeys: patch to fix build with gettext 0.25
Date: Sun, 06 Jul 2025 09:22:10 +0000
Message-ID: <422890.patch.95cad1d7e7f1@nixpkgs.nixlore.dev>
In-Reply-To: <422890@nixpkgs.nixlore.dev>
References: <422890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422890/commits/95cad1d7e7f15c9d281807420045c772bfe45915
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xb/xbindkeys/gettext-0.25.patch | 31 ++++++++++++++++++++
 pkgs/by-name/xb/xbindkeys/package.nix        |  3 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/xb/xbindkeys/gettext-0.25.patch

diff --git a/pkgs/by-name/xb/xbindkeys/gettext-0.25.patch b/pkgs/by-name/xb/xbindkeys/gettext-0.25.patch
new file mode 100644
index 000000000000..01204e341fa3
--- /dev/null
+++ b/pkgs/by-name/xb/xbindkeys/gettext-0.25.patch
@@ -0,0 +1,31 @@
+diff --git a/Makefile.am b/Makefile.am
+index 3257a0a..e39e8bc 100644
+--- a/Makefile.am
++++ b/Makefile.am
+@@ -35,3 +35,5 @@ endif
+ 
+ 
+ man_MANS = xbindkeys.1 $(man_MANS_TK)
++
++SUBDIRS =
+\ No newline at end of file
+diff --git a/configure.ac b/configure.ac
+index f039ca8..eb0c886 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -3,10 +3,15 @@ AC_INIT(xbindkeys, 1.8.7, hocwp@free.fr)
+ AC_PREREQ(2.54)
+ AC_COPYRIGHT(Copyright (C) Philippe Brochard <hocwp@free.fr>)
+ 
++AC_CONFIG_MACRO_DIRS([m4])
++
+ # Automake
+ AM_INIT_AUTOMAKE()
+ AM_MAINTAINER_MODE
+ 
++AM_GNU_GETTEXT_VERSION([0.25])
++AM_GNU_GETTEXT([external])
++
+ AC_CONFIG_SRCDIR([xbindkeys.c])
+ AM_CONFIG_HEADER(config.h)
+ 
diff --git a/pkgs/by-name/xb/xbindkeys/package.nix b/pkgs/by-name/xb/xbindkeys/package.nix
index 1dd877e85d0e..c2d7208bf857 100644
--- a/pkgs/by-name/xb/xbindkeys/package.nix
+++ b/pkgs/by-name/xb/xbindkeys/package.nix
@@ -16,6 +16,9 @@ stdenv.mkDerivation rec {
     sha256 = "1wl2vc5alisiwyk8m07y1ryq8w3ll9ym83j27g4apm4ixjl8d6x2";
   };
 
+  # FIXME: remove when gettext is fixed
+  patches = [ ./gettext-0.25.patch ];
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
