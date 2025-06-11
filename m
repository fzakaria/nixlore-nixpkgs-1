From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6Packages.qtdeclarative: drop upstreamed patches
Date: Wed, 11 Jun 2025 20:36:51 +0000
Message-ID: <415957.patch.a797b9038f73@nixpkgs.nixlore.dev>
In-Reply-To: <415957@nixpkgs.nixlore.dev>
References: <415957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415957/commits/a797b9038f738ec8aa4721789c61f2a7e01fe4a1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0bc3b6ac9f43acaa61e6dc3a6c3e9049b396ddaf)
---
 .../qt-6/modules/qtdeclarative/default.nix         | 14 --------------
 1 file changed, 14 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix b/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
index f28a180b5876..33361d867a53 100644
--- a/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
@@ -38,20 +38,6 @@ qtModule {
     })
     # add version specific QML import path
     ./use-versioned-import-path.patch
-
-    # The build attempts to sign qmltestrunner, which may already be signed, causing it to fail unless forced.
-    # FIXME: remove for 6.9.1
-    (fetchpatch2 {
-      url = "https://invent.kde.org/qt/qt/qtdeclarative/-/commit/8effbbcefd8cae27cd5da07b4ffe3aa86dad83bf.diff";
-      hash = "sha256-wKrKXdr1ddshpRVIZZ/dsn87wjPXSaoUvXT9edlPtzA=";
-    })
-
-    # Backport patch to fix qmlsc crash on "if + for"
-    # FIXME: remove for 6.9.1
-    (fetchpatch2 {
-      url = "https://github.com/qt/qtdeclarative/commit/d1aa2e8466bab73c3e4d120356238b482b55f02a.patch?full_index=1";
-      hash = "sha256-8W1xpULqESP81S4UbQugoU/D6KFy7DoTbJ3xfK9Q5PI=";
-    })
   ];
 
   preConfigure =
