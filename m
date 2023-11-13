From: "eryngion" <eryngion@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/26] Revert "qt5.qtwebchannel: omit "bin" output when cross compiling"
Date: Mon, 13 Nov 2023 22:01:30 +0000
Message-ID: <267311.patch.e11769134e56@nixpkgs.nixlore.dev>
In-Reply-To: <267311@nixpkgs.nixlore.dev>
References: <267311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267311/commits/e11769134e569055916080c1e03da65e7ab7cb0e
X-GitHub-Login: eryngion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why it was done.

This reverts commit 49e8d9db2f83003c0c5ac6c2df25104390f60519.
---
 pkgs/development/libraries/qt-5/modules/qtwebchannel.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/modules/qtwebchannel.nix b/pkgs/development/libraries/qt-5/modules/qtwebchannel.nix
index c92f6d56e13b..d10564534253 100644
--- a/pkgs/development/libraries/qt-5/modules/qtwebchannel.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtwebchannel.nix
@@ -1,6 +1,4 @@
 {
-  lib,
-  stdenv,
   qtModule,
   qtbase,
   qtdeclarative,
@@ -15,6 +13,6 @@ qtModule {
   outputs = [
     "out"
     "dev"
-  ]
-  ++ lib.optionals (stdenv.hostPlatform == stdenv.buildPlatform) [ "bin" ];
+    "bin"
+  ];
 }
