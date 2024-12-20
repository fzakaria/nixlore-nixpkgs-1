From: "Steffen Vogel" <post@steffenvogel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ppp: adopt
Date: Fri, 20 Dec 2024 21:55:26 +0000
Message-ID: <366940.patch.82ddcd88fb94@nixpkgs.nixlore.dev>
In-Reply-To: <366940@nixpkgs.nixlore.dev>
References: <366940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366940/commits/82ddcd88fb946ca54bdc12476689c39cfd2f37f2
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/pppd.nix            |  5 +++++
 pkgs/by-name/pp/ppp/package.nix | 23 ++++++++++++-----------
 2 files changed, 17 insertions(+), 11 deletions(-)

diff --git a/nixos/tests/pppd.nix b/nixos/tests/pppd.nix
index e6e581c5d05f..ad4927e9e67b 100644
--- a/nixos/tests/pppd.nix
+++ b/nixos/tests/pppd.nix
@@ -5,9 +5,14 @@ import ./make-test-python.nix (
       mode = "0640";
     };
   in
+  { pkgs, ... }:
   {
     name = "pppd";
 
+    meta = with pkgs.lib.maintainers; {
+      maintainers = [ stv0g ];
+    };
+
     nodes = {
       server =
         { config, pkgs, ... }:
diff --git a/pkgs/by-name/pp/ppp/package.nix b/pkgs/by-name/pp/ppp/package.nix
index b671e5880c5a..703498f162fa 100644
--- a/pkgs/by-name/pp/ppp/package.nix
+++ b/pkgs/by-name/pp/ppp/package.nix
@@ -1,13 +1,14 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, libpcap
-, libxcrypt
-, pkg-config
-, autoreconfHook
-, openssl
-, bash
-, nixosTests
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libpcap,
+  libxcrypt,
+  pkg-config,
+  autoreconfHook,
+  openssl,
+  bash,
+  nixosTests,
 }:
 
 stdenv.mkDerivation rec {
@@ -82,6 +83,6 @@ stdenv.mkDerivation rec {
       lgpl2
     ];
     platforms = platforms.linux;
-    maintainers = [ ];
+    maintainers = with maintainers; [ stv0g ];
   };
 }
