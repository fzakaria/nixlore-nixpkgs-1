From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] qt6: disable xcode version check on Darwin
Date: Tue, 04 Mar 2025 06:11:28 +0000
Message-ID: <386915.patch.4f232dbdd98d@nixpkgs.nixlore.dev>
In-Reply-To: <386915@nixpkgs.nixlore.dev>
References: <386915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386915/commits/4f232dbdd98d4fd2d9ced96cf274cf021fd0279f
X-GitHub-Login: blue7wings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We use xcbuild, not official xcode.

(cherry picked from commit c51a4944d1e60f1b8411e1287aa75ca2a346ccbc)
https://hydra.nixos.org/build/291077462/nixlog/1/tail
---
 pkgs/development/libraries/qt-6/modules/qtbase/default.nix | 1 +
 pkgs/development/libraries/qt-6/qtModule.nix               | 3 +++
 2 files changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
index 041882629ced..ae1061229f58 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
@@ -293,6 +293,7 @@ stdenv.mkDerivation rec {
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       "-DQT_FEATURE_rpath=OFF"
+      "-DQT_NO_XCODE_MIN_VERSION_CHECK=ON"
     ]
     ++ lib.optionals isCrossBuild [
       "-DQT_HOST_PATH=${pkgsBuildBuild.qt6.qtbase}"
diff --git a/pkgs/development/libraries/qt-6/qtModule.nix b/pkgs/development/libraries/qt-6/qtModule.nix
index afcabcd02dc0..6589fcbe42ac 100644
--- a/pkgs/development/libraries/qt-6/qtModule.nix
+++ b/pkgs/development/libraries/qt-6/qtModule.nix
@@ -38,6 +38,9 @@ stdenv.mkDerivation (
       (lib.warnIf (args ? qtInputs) "qt6.qtModule's qtInputs argument is deprecated" args.qtInputs or [ ])
       ++ (args.propagatedBuildInputs or [ ]);
 
+    cmakeFlags = args.cmakeFlags or [ ]
+      ++ lib.optional stdenv.hostPlatform.isDarwin "-DQT_NO_XCODE_MIN_VERSION_CHECK=ON";
+
     moveToDev = false;
 
     outputs =
