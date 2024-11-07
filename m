From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] libsForQt5.*: consistently build with the macOS 13 SDK
Date: Thu, 07 Nov 2024 10:45:23 +0000
Message-ID: <354201.patch.4e3c8f45a53f@nixpkgs.nixlore.dev>
In-Reply-To: <354201@nixpkgs.nixlore.dev>
References: <354201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354201/commits/4e3c8f45a53fdbcccaf7bc250a7da50a14a21149
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was changed for `qtbase` in
3be309eff11e2eb677199997cb653b1358ccd5fd, but affects Qt WebEngine
as well.
---
 pkgs/development/libraries/qt-5/modules/qtwebengine.nix | 5 ++---
 pkgs/development/libraries/qt-5/qtModule.nix            | 8 +++++---
 2 files changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
index 18d9d7459feb..38ad37fc0364 100644
--- a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
@@ -20,7 +20,7 @@
 , systemd
 , enableProprietaryCodecs ? true
 , gn
-, apple-sdk_13, cctools, cups, bootstrap_cmds, xcbuild, writeScriptBin
+, cctools, cups, bootstrap_cmds, xcbuild, writeScriptBin
 , ffmpeg ? null
 , lib, stdenv
 , version ? null
@@ -51,8 +51,7 @@ let
 
 in
 
-# Override the SDK because Qt WebEngine doesn’t seem to build using the 14.4 SDK.
-(qtModule.override { apple-sdk_for_qt = apple-sdk_13; }) ({
+qtModule ({
   pname = "qtwebengine";
   nativeBuildInputs = [
     bison flex git gperf ninja pkg-config (python.withPackages(ps: [ ps.html5lib ])) which gn nodejs
diff --git a/pkgs/development/libraries/qt-5/qtModule.nix b/pkgs/development/libraries/qt-5/qtModule.nix
index ee59ee76d9e9..10895ec07fd1 100644
--- a/pkgs/development/libraries/qt-5/qtModule.nix
+++ b/pkgs/development/libraries/qt-5/qtModule.nix
@@ -2,8 +2,8 @@
 , stdenv
 , buildPackages
 , mkDerivation
-, apple-sdk_14
-, apple-sdk_for_qt ? apple-sdk_14
+, apple-sdk_13
+, darwinMinVersionHook
 , perl
 , qmake
 , patches
@@ -28,7 +28,9 @@ mkDerivation (args // {
   buildInputs =
     args.buildInputs or [ ]
     # Per https://doc.qt.io/qt-5/macos.html#supported-versions
-    ++ lib.optionals stdenv.isDarwin [ apple-sdk_for_qt ];
+    ++ lib.optionals stdenv.isDarwin [
+      apple-sdk_13
+    ];
 
   nativeBuildInputs =
     (args.nativeBuildInputs or []) ++ [
