From: "Moritz Sanft" <58110325+msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mkosi: format
Date: Mon, 02 Sep 2024 08:00:06 +0000
Message-ID: <338962.patch.12f6399c1e6d@nixpkgs.nixlore.dev>
In-Reply-To: <338962@nixpkgs.nixlore.dev>
References: <338962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338962/commits/12f6399c1e6dc2159b5df63d80183908190e7629
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/virtualization/mkosi/default.nix | 127 +++++++++++---------
 1 file changed, 69 insertions(+), 58 deletions(-)

diff --git a/pkgs/tools/virtualization/mkosi/default.nix b/pkgs/tools/virtualization/mkosi/default.nix
index be3367930093..cd1a368edbe0 100644
--- a/pkgs/tools/virtualization/mkosi/default.nix
+++ b/pkgs/tools/virtualization/mkosi/default.nix
@@ -1,30 +1,31 @@
-{ lib
-, fetchFromGitHub
-, stdenv
-, python3
-, systemd
-, pandoc
-, kmod
-, gnutar
-, util-linux
-, cpio
-, bash
-, coreutils
-, btrfs-progs
-, libseccomp
-, replaceVars
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+  python3,
+  systemd,
+  pandoc,
+  kmod,
+  gnutar,
+  util-linux,
+  cpio,
+  bash,
+  coreutils,
+  btrfs-progs,
+  libseccomp,
+  replaceVars,
 
   # Python packages
-, setuptools
-, setuptools-scm
-, wheel
-, buildPythonApplication
-, pytestCheckHook
-, pefile
+  setuptools,
+  setuptools-scm,
+  wheel,
+  buildPythonApplication,
+  pytestCheckHook,
+  pefile,
 
   # Optional dependencies
-, withQemu ? false
-, qemu
+  withQemu ? false,
+  qemu,
 }:
 let
   # For systemd features used by mkosi, see
@@ -39,16 +40,21 @@ let
     withKernelInstall = true;
   };
 
-  python3pefile = python3.withPackages (ps: with ps; [
-    pefile
-  ]);
+  python3pefile = python3.withPackages (
+    ps: with ps; [
+      pefile
+    ]
+  );
 in
 buildPythonApplication rec {
   pname = "mkosi";
   version = "24.3-unstable-2024-08-28";
   format = "pyproject";
 
-  outputs = [ "out" "man" ];
+  outputs = [
+    "out"
+    "man"
+  ];
 
   src = fetchFromGitHub {
     owner = "systemd";
@@ -57,26 +63,29 @@ buildPythonApplication rec {
     hash = "sha256-rO/4ki2nAJQN2slmYuHKESGBBDMXC/ikGf6dMDcKFr4=";
   };
 
-  patches = [
-    (replaceVars ./0001-Use-wrapped-binaries-instead-of-Python-interpreter.patch {
-      UKIFY = "${systemdForMkosi}/lib/systemd/ukify";
-      PYTHON_PEFILE = "${python3pefile}/bin/python3.12";
-      MKOSI_SANDBOX = "~MKOSI_SANDBOX~"; # to satisfy replaceVars, will be replaced in postPatch
-    })
-    (replaceVars ./0002-Fix-library-resolving.patch {
-      LIBC = "${stdenv.cc.libc}/lib/libc.so.6";
-      LIBSECCOMP = "${libseccomp.lib}/lib/libseccomp.so.2";
-    })
-  ] ++ lib.optional withQemu (replaceVars ./0003-Fix-QEMU-firmware-path.patch {
-      QEMU_FIRMWARE = "${qemu}/share/qemu/firmware";
-    });
+  patches =
+    [
+      (replaceVars ./0001-Use-wrapped-binaries-instead-of-Python-interpreter.patch {
+        UKIFY = "${systemdForMkosi}/lib/systemd/ukify";
+        PYTHON_PEFILE = "${python3pefile}/bin/python3.12";
+        MKOSI_SANDBOX = "~MKOSI_SANDBOX~"; # to satisfy replaceVars, will be replaced in postPatch
+      })
+      (replaceVars ./0002-Fix-library-resolving.patch {
+        LIBC = "${stdenv.cc.libc}/lib/libc.so.6";
+        LIBSECCOMP = "${libseccomp.lib}/lib/libseccomp.so.2";
+      })
+    ]
+    ++ lib.optional withQemu (
+      replaceVars ./0003-Fix-QEMU-firmware-path.patch {
+        QEMU_FIRMWARE = "${qemu}/share/qemu/firmware";
+      }
+    );
 
-  postPatch =
-    ''
-      # As we need the $out reference, we can't use `replaceVars` here.
-      substituteInPlace mkosi/run.py \
-        --replace-fail '~MKOSI_SANDBOX~' "\"$out/bin/mkosi-sandbox\""
-    '';
+  postPatch = ''
+    # As we need the $out reference, we can't use `replaceVars` here.
+    substituteInPlace mkosi/run.py \
+      --replace-fail '~MKOSI_SANDBOX~' "\"$out/bin/mkosi-sandbox\""
+  '';
 
   nativeBuildInputs = [
     pandoc
@@ -85,18 +94,20 @@ buildPythonApplication rec {
     wheel
   ];
 
-  propagatedBuildInputs = [
-    bash
-    btrfs-progs
-    coreutils
-    cpio
-    gnutar
-    kmod
-    systemdForMkosi
-    util-linux
-  ] ++ lib.optional withQemu [
-    qemu
-  ];
+  propagatedBuildInputs =
+    [
+      bash
+      btrfs-progs
+      coreutils
+      cpio
+      gnutar
+      kmod
+      systemdForMkosi
+      util-linux
+    ]
+    ++ lib.optional withQemu [
+      qemu
+    ];
 
   postBuild = ''
     ./tools/make-man-page.sh
