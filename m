From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbus-test-runner: use regular gettext to fix build
Date: Sun, 13 Jul 2025 10:05:17 +0000
Message-ID: <424796.patch.7a0af8fd4a94@nixpkgs.nixlore.dev>
In-Reply-To: <424796@nixpkgs.nixlore.dev>
References: <424796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424796/commits/7a0af8fd4a944e55fe9407537c0f5ae55740170c
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`glib` gettext is deprecated and currently broken.
This fixes the build by using regular gettext instead.
---
 pkgs/by-name/db/dbus-test-runner/package.nix         |  7 +++++++
 .../db/dbus-test-runner/use-regular-gettext.patch    | 12 ++++++++++++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/by-name/db/dbus-test-runner/use-regular-gettext.patch

diff --git a/pkgs/by-name/db/dbus-test-runner/package.nix b/pkgs/by-name/db/dbus-test-runner/package.nix
index 225df1ebae0e..740b24c42f4c 100644
--- a/pkgs/by-name/db/dbus-test-runner/package.nix
+++ b/pkgs/by-name/db/dbus-test-runner/package.nix
@@ -12,6 +12,7 @@
   pkg-config,
   python3,
   xvfb-run,
+  gettext,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -24,6 +25,11 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-4yH19X98SVqpviCBIWzIX6FYHWxCbREpuKCNjQuTFDk=";
   };
 
+  patches = [
+    # glib gettext is deprecated and broken, so use regular gettext instead
+    ./use-regular-gettext.patch
+  ];
+
   postPatch = ''
     patchShebangs tests/test-wait-outputer
 
@@ -39,6 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     autoreconfHook
     glib # for autoconf macro, gtester, gdbus
+    gettext
     intltool
     pkg-config
   ];
diff --git a/pkgs/by-name/db/dbus-test-runner/use-regular-gettext.patch b/pkgs/by-name/db/dbus-test-runner/use-regular-gettext.patch
new file mode 100644
index 000000000000..f2eb2a3e61dc
--- /dev/null
+++ b/pkgs/by-name/db/dbus-test-runner/use-regular-gettext.patch
@@ -0,0 +1,12 @@
+--- a/configure.ac
++++ b/configure.ac
+@@ -46,7 +46,8 @@ GETTEXT_PACKAGE=dbus-test-runner
+ AC_SUBST(GETTEXT_PACKAGE)
+ AC_DEFINE_UNQUOTED(GETTEXT_PACKAGE, "$GETTEXT_PACKAGE", [Name of the default gettext domain])
+ 
+-AM_GLIB_GNU_GETTEXT
++AM_GNU_GETTEXT([external])
++AM_GNU_GETTEXT_VERSION([0.21])
+ 
+ ###########################
+ # gcov coverage reporting
