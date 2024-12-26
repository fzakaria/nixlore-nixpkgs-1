From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ppp: add withSystemd option
Date: Thu, 26 Dec 2024 21:13:25 +0000
Message-ID: <368416.patch.19047af2d8e7@nixpkgs.nixlore.dev>
In-Reply-To: <368416@nixpkgs.nixlore.dev>
References: <368416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368416/commits/19047af2d8e7247e410f7b90f9b79f599315d1f0
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not all platforms support systemd.  This fixes e.g. pkgsStatic.ppp.

Fixes: 899053142435 ("ppp: add systemd sd-notify support")
---
 pkgs/by-name/pp/ppp/package.nix | 22 +++++++++++++---------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/pp/ppp/package.nix b/pkgs/by-name/pp/ppp/package.nix
index 2316092ccfbc..562bc812dfd7 100644
--- a/pkgs/by-name/pp/ppp/package.nix
+++ b/pkgs/by-name/pp/ppp/package.nix
@@ -10,6 +10,7 @@
   openssl,
   pkg-config,
   stdenv,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdMinimal,
   systemdMinimal,
 }:
 
@@ -28,7 +29,7 @@ stdenv.mkDerivation rec {
     "--localstatedir=/var"
     "--sysconfdir=/etc"
     "--with-openssl=${openssl.dev}"
-    "--enable-systemd"
+    (lib.enableFeature withSystemd "systemd")
   ];
 
   nativeBuildInputs = [
@@ -36,14 +37,17 @@ stdenv.mkDerivation rec {
     autoreconfHook
   ];
 
-  buildInputs = [
-    bash
-    libpcap
-    libxcrypt
-    linux-pam
-    openssl
-    systemdMinimal
-  ];
+  buildInputs =
+    [
+      bash
+      libpcap
+      libxcrypt
+      linux-pam
+      openssl
+    ]
+    ++ lib.optionals withSystemd [
+      systemdMinimal
+    ];
 
   postPatch = ''
     for file in $(find -name Makefile.linux); do
