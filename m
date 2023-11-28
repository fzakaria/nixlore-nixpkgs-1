From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] qt6.qtbase: fix build on older macOS
Date: Tue, 28 Nov 2023 13:26:40 +0000
Message-ID: <270636.patch.f05eb35cd535@nixpkgs.nixlore.dev>
In-Reply-To: <270636@nixpkgs.nixlore.dev>
References: <270636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270636/commits/f05eb35cd5359d0fb4553a4921dfda23bd50722d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 64c132c42759d4bf3722e8e24905f86f02180567)
---
 pkgs/development/libraries/qt-6/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/default.nix b/pkgs/development/libraries/qt-6/default.nix
index 61642b482af3..220e60f5c371 100644
--- a/pkgs/development/libraries/qt-6/default.nix
+++ b/pkgs/development/libraries/qt-6/default.nix
@@ -55,6 +55,13 @@ let
           ./patches/0009-qtbase-find-qmlimportscanner-in-macdeployqt-via-envi.patch
           ./patches/0010-qtbase-check-in-the-QML-folder-of-this-library-does-.patch
           ./patches/0011-qtbase-derive-plugin-load-path-from-PATH.patch
+          # Revert "macOS: Silence warning about supporting secure state restoration"
+          # fix build with macOS sdk < 12.0
+          (fetchpatch2 {
+            url = "https://github.com/qt/qtbase/commit/fc1549c01445bb9c99d3ba6de8fa9da230614e72.patch";
+            revert = true;
+            hash = "sha256-cjB2sC4cvZn0UEc+sm6ZpjyC78ssqB1Kb5nlZQ15M4A=";
+          })
         ];
       };
       env = callPackage ./qt-env.nix { };
