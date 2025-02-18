From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openfortivpn: format
Date: Tue, 18 Feb 2025 15:18:55 +0000
Message-ID: <383130.patch.faf21a962761@nixpkgs.nixlore.dev>
In-Reply-To: <383130@nixpkgs.nixlore.dev>
References: <383130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383130/commits/faf21a9627612082ae91124e5ea316bd82168472
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openfortivpn/package.nix | 56 +++++++++++++-----------
 1 file changed, 31 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/op/openfortivpn/package.nix b/pkgs/by-name/op/openfortivpn/package.nix
index 1b1885965b21..147139d3d01d 100644
--- a/pkgs/by-name/op/openfortivpn/package.nix
+++ b/pkgs/by-name/op/openfortivpn/package.nix
@@ -1,13 +1,14 @@
-{ stdenv
-, lib
-, fetchFromGitHub
-, autoreconfHook
-, pkg-config
-, openssl
-, ppp
-, systemd
-, withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd
-, withPpp ? stdenv.hostPlatform.isLinux
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  autoreconfHook,
+  pkg-config,
+  openssl,
+  ppp,
+  systemd,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
+  withPpp ? stdenv.hostPlatform.isLinux,
 }:
 
 stdenv.mkDerivation rec {
@@ -27,21 +28,26 @@ stdenv.mkDerivation rec {
       --replace '$(DESTDIR)$(confdir)' /tmp
   '';
 
-  nativeBuildInputs = [ autoreconfHook pkg-config ];
-
-  buildInputs = [
-    openssl
-  ]
-  ++ lib.optional withSystemd systemd
-  ++ lib.optional withPpp ppp;
-
-  configureFlags = [
-    "--sysconfdir=/etc"
-  ]
-  ++ lib.optional withSystemd "--with-systemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
-  ++ lib.optional withPpp "--with-pppd=${ppp}/bin/pppd"
-  # configure: error: cannot check for file existence when cross compiling
-  ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) "--disable-proc";
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  buildInputs =
+    [
+      openssl
+    ]
+    ++ lib.optional withSystemd systemd
+    ++ lib.optional withPpp ppp;
+
+  configureFlags =
+    [
+      "--sysconfdir=/etc"
+    ]
+    ++ lib.optional withSystemd "--with-systemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
+    ++ lib.optional withPpp "--with-pppd=${ppp}/bin/pppd"
+    # configure: error: cannot check for file existence when cross compiling
+    ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) "--disable-proc";
 
   enableParallelBuilding = true;
 
