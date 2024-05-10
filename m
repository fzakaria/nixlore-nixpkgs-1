From: "Scott Windsor" <swindsor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] x3270: add openssl and readline to build inputs
Date: Fri, 10 May 2024 02:25:58 +0000
Message-ID: <310486.patch.16e9ab20a929@nixpkgs.nixlore.dev>
In-Reply-To: <310486@nixpkgs.nixlore.dev>
References: <310486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310486/commits/16e9ab20a929c851f73616dbd8e52157debbb6c3
X-GitHub-Login: sentientmonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are optional dependencies but required if you need ssl integration
and readline support
---
 pkgs/applications/terminal-emulators/x3270/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/terminal-emulators/x3270/default.nix b/pkgs/applications/terminal-emulators/x3270/default.nix
index 010345aa03df..2e901e5af876 100644
--- a/pkgs/applications/terminal-emulators/x3270/default.nix
+++ b/pkgs/applications/terminal-emulators/x3270/default.nix
@@ -18,6 +18,8 @@
 , fontbitstream100dpi
 , tcl
 , ncurses
+, openssl
+, readline
 }:
 let
   majorVersion = "4";
@@ -66,6 +68,8 @@ stdenv.mkDerivation rec {
     tcl
     ncurses
     expat
+    openssl
+    readline
   ] ++ lib.optionals stdenv.isDarwin [ libiconv darwin.apple_sdk.frameworks.Security ];
 
   meta = with lib; {
