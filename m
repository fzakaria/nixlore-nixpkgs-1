From: "paparodeo" <170618376+paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] xqilla: unbreak darwin; add required frameworks
Date: Mon, 27 May 2024 11:30:24 +0000
Message-ID: <315062.patch.560e07166b01@nixpkgs.nixlore.dev>
In-Reply-To: <315062@nixpkgs.nixlore.dev>
References: <315062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315062/commits/560e07166b01c9beb4dcf9dc985bfe5d7423c520
X-GitHub-Login: mradalbert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d32beebac23f7f237de24a9ba8c0ccc039566b6d)
---
 pkgs/development/tools/xqilla/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/xqilla/default.nix b/pkgs/development/tools/xqilla/default.nix
index 37f16d8da4bd..ad568f42673c 100644
--- a/pkgs/development/tools/xqilla/default.nix
+++ b/pkgs/development/tools/xqilla/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, fetchpatch, xercesc }:
+{ lib, stdenv, fetchurl, fetchpatch, darwin, xercesc }:
 
 stdenv.mkDerivation rec {
   pname = "xqilla";
@@ -23,6 +23,13 @@ stdenv.mkDerivation rec {
     "CXXFLAGS=-std=c++14"
   ];
 
+  buildInputs = [
+    xercesc
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin (with darwin.apple_sdk.frameworks; [
+    CoreServices
+    SystemConfiguration
+  ]);
+
   meta = with lib; {
     description = "An XQuery and XPath 2 library and command line utility written in C++, implemented on top of the Xerces-C library";
     mainProgram = "xqilla";
