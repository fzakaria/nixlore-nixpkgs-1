From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] iksemel: update to newer texinfo
Date: Mon, 09 Jun 2025 01:17:50 +0000
Message-ID: <415152.patch.e9339c6ff3ad@nixpkgs.nixlore.dev>
In-Reply-To: <415152@nixpkgs.nixlore.dev>
References: <415152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415152/commits/e9339c6ff3ad5589c6de826f51194e1634315a29
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/iksemel/default.nix |  4 +++
 .../libraries/iksemel/update-texinfo.diff     | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  6 ++--
 3 files changed, 34 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/libraries/iksemel/update-texinfo.diff

diff --git a/pkgs/development/libraries/iksemel/default.nix b/pkgs/development/libraries/iksemel/default.nix
index 440790d97ec9..2da0131aa340 100644
--- a/pkgs/development/libraries/iksemel/default.nix
+++ b/pkgs/development/libraries/iksemel/default.nix
@@ -20,6 +20,10 @@ stdenv.mkDerivation rec {
     sha256 = "1xv302p344hnpxqcgs3z6wwxhrik39ckgfw5cjyrw0dkf316z9yh";
   };
 
+  patches = [
+    ./update-texinfo.diff
+  ];
+
   nativeBuildInputs = [
     pkg-config
     autoreconfHook
diff --git a/pkgs/development/libraries/iksemel/update-texinfo.diff b/pkgs/development/libraries/iksemel/update-texinfo.diff
new file mode 100644
index 000000000000..2b5258f8abec
--- /dev/null
+++ b/pkgs/development/libraries/iksemel/update-texinfo.diff
@@ -0,0 +1,28 @@
+diff --git a/doc/iksemel.texi b/doc/iksemel.texi
+index f57779c..2a7fb31 100644
+--- a/doc/iksemel.texi
++++ b/doc/iksemel.texi
+@@ -1,7 +1,6 @@
+ \input texinfo @c -*-texinfo-*-
+ @c %**start of header
+ @setfilename iksemel
+-@setcontentsaftertitlepage
+ @settitle Iksemel Programmers Manual
+ @set VERSION 1.2
+ @c %**end of header
+@@ -24,6 +23,8 @@ MA 02111-1307, USA.
+ 
+ @end titlepage
+ 
++@contents
++
+ @ifinfo
+ @node Top, , , (dir)
+ @top iksemel Programmers Manual
+@@ -1538,6 +1539,4 @@ Jabber Protocol Documents @url{http://www.jabber.org/protocol/}
+ @unnumbered Function Index
+ @printindex fn
+ 
+-
+-@contents
+ @bye
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0f2545fc9ec4..9ddee7c88c72 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7690,7 +7690,7 @@ with pkgs;
   texinfoPackages = callPackages ../development/tools/misc/texinfo/packages.nix { };
   inherit (texinfoPackages)
     texinfo6_5 # needed for allegro
-    texinfo6_7 # needed for gpm, iksemel and fwknop
+    texinfo6_7 # needed for gpm and fwknop
     texinfo6
     texinfo7
     ;
@@ -12835,9 +12835,7 @@ with pkgs;
     subversionSupport = true;
   };
 
-  iksemel = callPackage ../development/libraries/iksemel {
-    texinfo = buildPackages.texinfo6_7; # Uses @setcontentsaftertitlepage, removed in 6.8.
-  };
+  iksemel = callPackage ../development/libraries/iksemel { };
 
   avalonia-ilspy = callPackage ../applications/misc/avalonia-ilspy {
     inherit (darwin) autoSignDarwinBinariesHook;
