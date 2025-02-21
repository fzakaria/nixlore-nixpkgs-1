From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocserv: 1.2.4 -> 1.3.0
Date: Fri, 21 Feb 2025 21:08:41 +0000
Message-ID: <384043.patch.ad1476736b98@nixpkgs.nixlore.dev>
In-Reply-To: <384043@nixpkgs.nixlore.dev>
References: <384043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384043/commits/ad1476736b985ef887856646fb0dfdd4236a96b4
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package now requires ipcalc as dependency. Added that.
The libgssglue dependency doesn't seem required or change the output of the build. Removed it therefore.
Also some cleanup of the general package definition was performed.

Version Changelog:

- Switch to https://github.com/nodejs/llhttp from http-parser. http-parser was a liability as an unmaintained project
- Bump the number of groups per account from 128 to 512
- Allow connecting users to select an authgroup by appending the group name to the URL, as in https://vpn.example.com/groupname; this introduces the select-group-by-url config option.
- Informational messages due to configuration loading are not printed during worker initialization.

Source: https://gitlab.com/openconnect/ocserv/-/blob/1.3.0/NEWS

Co-authored-by: Gaétan Lepage <33058747+GaetanLepage@users.noreply.github.com>
---
 pkgs/by-name/oc/ocserv/package.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/oc/ocserv/package.nix b/pkgs/by-name/oc/ocserv/package.nix
index f6dbd0116827..60ce8def4355 100644
--- a/pkgs/by-name/oc/ocserv/package.nix
+++ b/pkgs/by-name/oc/ocserv/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitLab,
   autoreconfHook,
   pkg-config,
+  ipcalc,
   nettle,
   gnutls,
   libev,
@@ -14,21 +15,20 @@
   gperf,
   readline,
   lz4,
-  libgssglue,
   ronn,
   pam,
   libxcrypt,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ocserv";
-  version = "1.2.4";
+  version = "1.3.0";
 
   src = fetchFromGitLab {
     owner = "openconnect";
     repo = "ocserv";
-    rev = version;
-    hash = "sha256-IYiYC9oAw35YjpptUEnhuZQqoDevku25r7qi6SG8xtk=";
+    tag = finalAttrs.version;
+    hash = "sha256-oZ1t1BTCdsq1jpa7LfzRGwQNTROHH9/lLBT2WAvj5h4=";
   };
 
   nativeBuildInputs = [
@@ -38,6 +38,7 @@ stdenv.mkDerivation rec {
     ronn
   ];
   buildInputs = [
+    ipcalc
     nettle
     gnutls
     libev
@@ -47,15 +48,14 @@ stdenv.mkDerivation rec {
     libseccomp
     readline
     lz4
-    libgssglue
     pam
     libxcrypt
   ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://gitlab.com/openconnect/ocserv";
-    license = licenses.gpl2Plus;
+    license = lib.licenses.gpl2Plus;
     description = "OpenConnect VPN server (ocserv), a server for the OpenConnect VPN client";
-    maintainers = with maintainers; [ neverbehave ];
+    maintainers = with lib.maintainers; [ neverbehave ];
   };
-}
+})
