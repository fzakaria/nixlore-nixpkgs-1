From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] luckybackup: libsForQt5.callPackage -> callPackage
Date: Fri, 27 Sep 2024 19:59:26 +0000
Message-ID: <344939.patch.f6882726d8f6@nixpkgs.nixlore.dev>
In-Reply-To: <344939@nixpkgs.nixlore.dev>
References: <344939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344939/commits/f6882726d8f62259668c1090ac3fe461b39c1185
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/luckybackup/default.nix | 12 ++++++------
 pkgs/top-level/all-packages.nix           |  4 +---
 2 files changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/backup/luckybackup/default.nix b/pkgs/tools/backup/luckybackup/default.nix
index 6fd32a2ceb44..8f51f494b742 100644
--- a/pkgs/tools/backup/luckybackup/default.nix
+++ b/pkgs/tools/backup/luckybackup/default.nix
@@ -1,9 +1,9 @@
-{ mkDerivation, lib, fetchurl
-, pkg-config, libtool, qmake
-, rsync, ssh
+{ stdenv, lib, fetchurl
+, pkg-config, libtool, qt5
+, rsync, openssh
 }:
 
-mkDerivation rec {
+stdenv.mkDerivation rec {
   pname = "luckybackup";
   version = "0.5.0";
 
@@ -12,9 +12,9 @@ mkDerivation rec {
     sha256 = "0nwjsk1j33pm8882jbj8h6nxn6n5ab9dxqpqkay65pfbhcjay0g8";
   };
 
-  buildInputs = [ rsync ssh ];
+  buildInputs = [ rsync openssh ];
 
-  nativeBuildInputs = [ pkg-config libtool qmake ];
+  nativeBuildInputs = [ pkg-config libtool qt5.qmake qt5.wrapQtAppsHook ];
 
   prePatch = ''
     for File in luckybackup.pro menu/luckybackup-pkexec \
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2bdc99a11d17..a2d0f76293fa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7203,9 +7203,7 @@ with pkgs;
 
   evtx = callPackage ../tools/security/evtx { };
 
-  luckybackup = libsForQt5.callPackage ../tools/backup/luckybackup {
-    ssh = openssh;
-  };
+  luckybackup = callPackage ../tools/backup/luckybackup { };
 
   kics = callPackage ../tools/admin/kics { };
 
