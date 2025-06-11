From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] qt6Packages.qtwayland: drop upstreamed patch
Date: Wed, 11 Jun 2025 21:45:51 +0000
Message-ID: <415974.patch.17c95699b9d5@nixpkgs.nixlore.dev>
In-Reply-To: <415974@nixpkgs.nixlore.dev>
References: <415974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415974/commits/17c95699b9d5d7f0f54d8290afca21e60659cf23
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 78a125c8827b943ea34ce85dee80b511ca8f8c20)
---
 pkgs/development/libraries/qt-6/modules/qtwayland.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtwayland.nix b/pkgs/development/libraries/qt-6/modules/qtwayland.nix
index ad5fdd6dfea9..ae34492453c5 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwayland.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwayland.nix
@@ -9,21 +9,11 @@
   wayland-scanner,
   pkg-config,
   libdrm,
-  fetchpatch,
 }:
 
 qtModule {
   pname = "qtwayland";
 
-  # Backport fix for popups not rendering properly
-  # FIXME: remove in 6.9.1
-  patches = [
-    (fetchpatch {
-      url = "https://invent.kde.org/qt/qt/qtwayland/-/commit/e4556c59f0c8250da7c16759432b2ac0a5ac9d9f.patch";
-      hash = "sha256-wRNXBwecuULn5MD87HP20uSuxHiuQslKp20DIuCGheM=";
-    })
-  ];
-
   # wayland-scanner needs to be propagated as both build
   # (for the wayland-scanner binary) and host (for the
   # actual wayland.xml protocol definition)
