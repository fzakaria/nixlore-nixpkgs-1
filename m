From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] pinentry_mac: fix build with gettext 0.25
Date: Fri, 04 Jul 2025 14:10:27 +0000
Message-ID: <422427.patch.ef5a70707714@nixpkgs.nixlore.dev>
In-Reply-To: <422427@nixpkgs.nixlore.dev>
References: <422427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422427/commits/ef5a7070771491637f4b234f76c2951afe7d4079
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/pinentry/gettext-0.25.patch | 13 +++++++++++++
 pkgs/tools/security/pinentry/mac.nix            |  4 ++++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/tools/security/pinentry/gettext-0.25.patch

diff --git a/pkgs/tools/security/pinentry/gettext-0.25.patch b/pkgs/tools/security/pinentry/gettext-0.25.patch
new file mode 100644
index 000000000000..b686d960f4c5
--- /dev/null
+++ b/pkgs/tools/security/pinentry/gettext-0.25.patch
@@ -0,0 +1,13 @@
+diff --git a/configure.ac b/configure.ac
+index 1b3ded6..0b78e69 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -358,6 +358,8 @@ if test "$pinentry_tty" = "yes"; then
+            [The TTY version of Pinentry is to be build])
+ fi
+ 
++AM_GNU_GETTEXT_VERSION([0.21])
++AM_GNU_GETTEXT([external])
+ 
+ dnl
+ dnl Additional checks pinentry Curses.
diff --git a/pkgs/tools/security/pinentry/mac.nix b/pkgs/tools/security/pinentry/mac.nix
index 79307a445168..59e5f1cad613 100644
--- a/pkgs/tools/security/pinentry/mac.nix
+++ b/pkgs/tools/security/pinentry/mac.nix
@@ -25,6 +25,10 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-QnDuqFrI/U7aZ5WcOCp5vLE+w59LVvDGOFNQy9fSy70=";
   };
 
+  patches = [
+    ./gettext-0.25.patch
+  ];
+
   # use pregenerated nib files because generating them requires XCode
   postPatch = ''
     cp -r ${./mac/Main.nib} macosx/Main.nib
