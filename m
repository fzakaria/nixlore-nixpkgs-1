From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] httping: format with nixfmt-rfc-style
Date: Fri, 29 Mar 2024 22:40:07 +0000
Message-ID: <300106.patch.ca26bc13e27a@nixpkgs.nixlore.dev>
In-Reply-To: <300106@nixpkgs.nixlore.dev>
References: <300106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300106/commits/ca26bc13e27a433de50cb3a1b71e1818d6d0e5bc
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/httping/default.nix | 29 ++++++++++++-----------
 1 file changed, 15 insertions(+), 14 deletions(-)

diff --git a/pkgs/tools/networking/httping/default.nix b/pkgs/tools/networking/httping/default.nix
index 1933dc41de0f..087e002723e5 100644
--- a/pkgs/tools/networking/httping/default.nix
+++ b/pkgs/tools/networking/httping/default.nix
@@ -1,12 +1,13 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, fetchpatch
-, fftw ? null
-, gettext
-, libintl
-, ncurses
-, openssl
+{
+  fetchFromGitHub,
+  fetchpatch,
+  fftw ? null,
+  gettext,
+  lib,
+  libintl,
+  ncurses,
+  openssl,
+  stdenv,
 }:
 
 stdenv.mkDerivation rec {
@@ -16,7 +17,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "folkertvanheusden";
     repo = "HTTPing";
-    rev = "v${version}";
+    rev = "refs/tags/v${version}";
     hash = "sha256-aExTXXtW03UKMuMjTMx1k/MUpcRMh1PdSPkDGH+Od70=";
   };
 
@@ -47,17 +48,17 @@ stdenv.mkDerivation rec {
   ];
 
   meta = with lib; {
-    homepage = "https://vanheusden.com/httping";
     description = "ping with HTTP requests";
+    homepage = "https://vanheusden.com/httping";
+    license = licenses.agpl3Only;
     longDescription = ''
       Give httping an url, and it'll show you how long it takes to connect,
       send a request and retrieve the reply (only the headers). Be aware that
       the transmission across the network also takes time! So it measures the
       latency of the webserver + network. It supports IPv6.
     '';
-    license = licenses.agpl3Only;
-    maintainers = [];
-    platforms = platforms.linux ++ platforms.darwin;
     mainProgram = "httping";
+    maintainers = [ ];
+    platforms = platforms.linux ++ platforms.darwin;
   };
 }
