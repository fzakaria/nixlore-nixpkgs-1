From: "Kenny Strawn" <Kenny.Strawn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Update dependency list
Date: Thu, 08 Feb 2024 19:17:39 +0000
Message-ID: <287296.patch.32a431b84a2f@nixpkgs.nixlore.dev>
In-Reply-To: <287296@nixpkgs.nixlore.dev>
References: <287296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287296/commits/32a431b84a2f070cf78bcd0a812b09bab4947399
X-GitHub-Login: kennystrawnmusic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/nmap/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/security/nmap/default.nix b/pkgs/tools/security/nmap/default.nix
index b5a60e752dea..1d6af55f8cff 100644
--- a/pkgs/tools/security/nmap/default.nix
+++ b/pkgs/tools/security/nmap/default.nix
@@ -1,7 +1,6 @@
-{ lib, stdenv, fetchurl, libpcap, pkg-config, openssl, lua5_4
+{ lib, stdenv, fetchurl, libpcap, pkg-config, openssl, lua5_4, gtk3, gobject-introspection, python3
 , pcre, libssh2
 , withLua ? true
-, pkgs ? import <nixpkgs>
 }:
 
 stdenv.mkDerivation rec {
@@ -38,8 +37,8 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     pkg-config
-    pkgs.gobject-introspection
-    (pkgs.python3.withPackages(pypkgs: [
+    gobject-introspection
+    (python3.withPackages(pypkgs: [
       pypkgs.pygobject3
     ]))
     wrapGAppsHook
