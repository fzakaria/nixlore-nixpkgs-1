From: "Adrian Pistol" <vifino@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] chrony: run nixfmt-rfc-style
Date: Sun, 06 Oct 2024 11:11:46 +0000
Message-ID: <346858.patch.c7b824325098@nixpkgs.nixlore.dev>
In-Reply-To: <346858@nixpkgs.nixlore.dev>
References: <346858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346858/commits/c7b8243250984dc32ab038c9e00a7518aa4dc9be
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chrony/package.nix | 55 +++++++++++++++++++++++-------
 1 file changed, 43 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ch/chrony/package.nix b/pkgs/by-name/ch/chrony/package.nix
index b18cc5642285..39f957b27bb5 100644
--- a/pkgs/by-name/ch/chrony/package.nix
+++ b/pkgs/by-name/ch/chrony/package.nix
@@ -1,7 +1,18 @@
-{ lib, stdenv, fetchurl, pkg-config
-, gnutls, libedit, nspr, nss, readline, texinfo
-, libcap, libseccomp, pps-tools
-, nixosTests
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  gnutls,
+  libedit,
+  nspr,
+  nss,
+  readline,
+  texinfo,
+  libcap,
+  libseccomp,
+  pps-tools,
+  nixosTests,
 }:
 
 stdenv.mkDerivation rec {
@@ -13,12 +24,27 @@ stdenv.mkDerivation rec {
     hash = "sha256-Gf4dn0Zk1EWmmpbHHo/bYLzY3yTHPROG4CKH9zZq1CI=";
   };
 
-  outputs = [ "out" "man" ];
+  outputs = [
+    "out"
+    "man"
+  ];
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [ gnutls libedit nspr nss readline texinfo ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [ libcap libseccomp pps-tools ];
+  buildInputs =
+    [
+      gnutls
+      libedit
+      nspr
+      nss
+      readline
+      texinfo
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      libcap
+      libseccomp
+      pps-tools
+    ];
 
   configureFlags = [
     "--enable-ntp-signd"
@@ -37,14 +63,19 @@ stdenv.mkDerivation rec {
 
   hardeningEnable = [ "pie" ];
 
-  passthru.tests = { inherit (nixosTests) chrony chrony-ptp; };
+  passthru.tests = {
+    inherit (nixosTests) chrony chrony-ptp;
+  };
 
-  meta = with lib; {
+  meta = {
     description = "Sets your computer's clock from time servers on the Net";
     homepage = "https://chrony.tuxfamily.org/";
-    license = licenses.gpl2Only;
-    platforms = with platforms; linux ++ freebsd ++ openbsd;
-    maintainers = with maintainers; [ fpletz thoughtpolice ];
+    license = lib.licenses.gpl2Only;
+    platforms = with lib.platforms; linux ++ freebsd ++ openbsd;
+    maintainers = with lib.maintainers; [
+      fpletz
+      thoughtpolice
+    ];
 
     longDescription = ''
       Chronyd is a daemon which runs in background on the system. It obtains
