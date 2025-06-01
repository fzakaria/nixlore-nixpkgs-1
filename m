From: =?utf-8?q?Kalle_Ahlstr=C3=B6m?= <kalle.ahlstrom@nitor.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] intune-portal: fix openssl version mismatch
Date: Sun, 01 Jun 2025 21:14:46 +0000
Message-ID: <413038.patch.eac0b8db576e@nixpkgs.nixlore.dev>
In-Reply-To: <413038@nixpkgs.nixlore.dev>
References: <413038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413038/commits/eac0b8db576e5de5bb702c5b627342a07ff6b6dc
X-GitHub-Login: kahlstrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intune-portal/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/intune-portal/package.nix b/pkgs/by-name/in/intune-portal/package.nix
index f5342ec6aedc..139593535c3e 100644
--- a/pkgs/by-name/in/intune-portal/package.nix
+++ b/pkgs/by-name/in/intune-portal/package.nix
@@ -6,7 +6,7 @@
   libuuid,
   xorg,
   curlMinimal,
-  openssl,
+  openssl_3,
   libsecret,
   webkitgtk_4_0,
   libsoup_2_4,
@@ -22,6 +22,11 @@
   dbus,
   nixosTests,
 }:
+let
+  curlMinimal_openssl_3 = curlMinimal.override {
+    openssl = openssl_3;
+  };
+in
 stdenv.mkDerivation rec {
   pname = "intune-portal";
   version = "1.2405.17-jammy";
@@ -40,8 +45,8 @@ stdenv.mkDerivation rec {
           stdenv.cc.cc
           libuuid
           xorg.libX11
-          curlMinimal
-          openssl
+          curlMinimal_openssl_3
+          openssl_3
           libsecret
           webkitgtk_4_0
           libsoup_2_4
