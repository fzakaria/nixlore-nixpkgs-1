From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] gettext: make libiconv optional
Date: Thu, 28 Mar 2024 03:55:09 +0000
Message-ID: <299647.patch.e0dd875c58f9@nixpkgs.nixlore.dev>
In-Reply-To: <299647@nixpkgs.nixlore.dev>
References: <299647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299647/commits/e0dd875c58f963c186655f171e1494a7246d7e1e
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Controlled by enableLibiconv (default as (!stdenv.isLinux &&
!stdenv.hostPlatform.isCygwin)).
---
 pkgs/by-name/ge/gettext/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gettext/package.nix b/pkgs/by-name/ge/gettext/package.nix
index df3b146518c0..1abcb2a94c2f 100644
--- a/pkgs/by-name/ge/gettext/package.nix
+++ b/pkgs/by-name/ge/gettext/package.nix
@@ -4,6 +4,9 @@
 , libiconv
 , stdenv
 , xz
+
+# HACK, see #10874 (and 14664)
+, enableLibiconv ? (!stdenv.isLinux && !stdenv.hostPlatform.isCygwin)
 }:
 
 # Note: this package is used for bootstrapping fetchurl, and thus cannot use
@@ -62,8 +65,7 @@ stdenv.mkDerivation (finalAttrs: ({
   buildInputs = lib.optionals (!stdenv.hostPlatform.isMinGW) [
     bash
   ]
-  ++ lib.optionals (!stdenv.isLinux && !stdenv.hostPlatform.isCygwin) [
-    # HACK, see #10874 (and 14664)
+  ++ lib.optionals enableLibiconv [
     libiconv
   ];
 
