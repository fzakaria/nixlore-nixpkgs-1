From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfsprogs: fix build
Date: Wed, 12 Feb 2025 08:44:43 +0000
Message-ID: <381400.patch.4865ae3eef88@nixpkgs.nixlore.dev>
In-Reply-To: <381400@nixpkgs.nixlore.dev>
References: <381400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381400/commits/4865ae3eef8833b28667b9d344b08b70f39a8985
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xfsprogs/package.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/by-name/xf/xfsprogs/package.nix b/pkgs/by-name/xf/xfsprogs/package.nix
index 86cc97764b9f..6ff404ce7f3a 100644
--- a/pkgs/by-name/xf/xfsprogs/package.nix
+++ b/pkgs/by-name/xf/xfsprogs/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPackages,
   fetchurl,
+  autoreconfHook,
   gettext,
   pkg-config,
   icu,
@@ -22,6 +23,14 @@ stdenv.mkDerivation rec {
     hash = "sha256-CDJAckfbeRzHDe+W5+JUvW7fBD3ISoCmLzzNbj3/0yk=";
   };
 
+  patches = [
+    (fetchurl {
+      name = "icu76.patch";
+      url = "https://lore.kernel.org/linux-xfs/20250212081649.3502717-1-hi@alyssa.is/raw";
+      hash = "sha256-Z7BW0B+/5eHWXdHre++wRtdbU/P6XZqudYx6EK5msIU=";
+    })
+  ];
+
   outputs = [
     "bin"
     "dev"
@@ -31,6 +40,7 @@ stdenv.mkDerivation rec {
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
   nativeBuildInputs = [
+    autoreconfHook
     gettext
     pkg-config
     libuuid # codegen tool uses libuuid
@@ -61,6 +71,12 @@ stdenv.mkDerivation rec {
     patchShebangs ./install-sh
   '';
 
+  # The default --force would replace xfsprogs' custom install-sh.
+  autoreconfFlags = [
+    "--install"
+    "--verbose"
+  ];
+
   configureFlags = [
     "--disable-lib64"
     "--with-systemd-unit-dir=${placeholder "out"}/lib/systemd/system"
