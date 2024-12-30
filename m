From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pam_ldap: src from GitHub, fix license, add changelog, finalAttrs
Date: Mon, 30 Dec 2024 01:31:42 +0000
Message-ID: <369276.patch.ec8ab9d77154@nixpkgs.nixlore.dev>
In-Reply-To: <369276@nixpkgs.nixlore.dev>
References: <369276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369276/commits/ec8ab9d7715482cf333fe5c38c08ff5e5540d995
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/by-name/pa/pam_ldap/package.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/pa/pam_ldap/package.nix b/pkgs/by-name/pa/pam_ldap/package.nix
index 98f0c1b493f5..7da79331c360 100644
--- a/pkgs/by-name/pa/pam_ldap/package.nix
+++ b/pkgs/by-name/pa/pam_ldap/package.nix
@@ -1,18 +1,21 @@
 {
+  lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
   pam,
   openldap,
   perl,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "pam_ldap";
   version = "186";
 
-  src = fetchurl {
-    url = "https://www.padl.com/download/pam_ldap-${version}.tar.gz";
-    sha256 = "0lv4f7hc02jrd2l3gqxd247qq62z11sp3fafn8lgb8ymb7aj5zn8";
+  src = fetchFromGitHub {
+    owner = "PADL";
+    repo = "pam_ldap";
+    rev = "d1c2e08e4b023708648e2d720add19da6caf77d0";
+    hash = "sha256-W0n01HqWZaEoVShXJyND3xGe+snClGm+GZRw7P4fX10=";
   };
 
   postPatch = ''
@@ -33,11 +36,12 @@ stdenv.mkDerivation rec {
   meta = {
     homepage = "https://www.padl.com/OSS/pam_ldap.html";
     description = "LDAP backend for PAM";
+    changelog = "https://github.com/PADL/pam_ldap/blob/master/ChangeLog";
     longDescription = ''
       The pam_ldap module provides the means for Solaris and Linux servers and
       workstations to authenticate against LDAP directories, and to change their
       passwords in the directory.'';
-    license = "LGPL";
+    license = lib.licenses.gpl2;
     inherit (pam.meta) platforms;
   };
-}
+})
