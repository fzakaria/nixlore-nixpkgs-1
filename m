From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] libqt5pas: Don't rely on mkDerivation from libsForQt5 anymore
Date: Wed, 25 Dec 2024 21:21:24 +0000
Message-ID: <368201.patch.62738972ed7f@nixpkgs.nixlore.dev>
In-Reply-To: <368201@nixpkgs.nixlore.dev>
References: <368201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368201/commits/62738972ed7f83462d80ab9ca6cd5292a47752a5
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Qt5 is not the only supported Qt version, and Qt6 dropped the scope-specific mkDerivation.
---
 pkgs/development/compilers/fpc/libqt5pas.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/fpc/libqt5pas.nix b/pkgs/development/compilers/fpc/libqt5pas.nix
index 209a749846dc..3c7d226bbbd8 100644
--- a/pkgs/development/compilers/fpc/libqt5pas.nix
+++ b/pkgs/development/compilers/fpc/libqt5pas.nix
@@ -1,5 +1,5 @@
 {
-  mkDerivation,
+  stdenv,
   lib,
   lazarus,
   qmake,
@@ -7,7 +7,7 @@
   qtx11extras,
 }:
 
-mkDerivation {
+stdenv.mkDerivation {
   pname = "libqt5pas";
   inherit (lazarus) version src;
 
@@ -25,6 +25,8 @@ mkDerivation {
     qtx11extras
   ];
 
+  dontWrapQtApps = true;
+
   meta = with lib; {
     description = "Free Pascal Qt5 binding library";
     homepage = "https://wiki.freepascal.org/Qt5_Interface#libqt5pas";
