From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] qt6.qtdeclarative: add sigtool on Darwin
Date: Thu, 03 Apr 2025 21:35:36 +0000
Message-ID: <395862.patch.5ee44006365d@nixpkgs.nixlore.dev>
In-Reply-To: <395862@nixpkgs.nixlore.dev>
References: <395862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395862/commits/5ee44006365d2b2f184eef6dd6a2ec64561d8a4a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed since 6.9
---
 .../libraries/qt-6/modules/qtdeclarative/default.nix         | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix b/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
index 2606c678880c..fe554c46e2a3 100644
--- a/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
@@ -5,6 +5,7 @@
   qtshadertools,
   qtsvg,
   openssl,
+  darwin,
   stdenv,
   lib,
   pkgsBuildBuild,
@@ -23,6 +24,10 @@ qtModule {
   ];
   strictDeps = true;
 
+  nativeBuildInputs = lib.optionals stdenv.isDarwin [
+    darwin.sigtool
+  ];
+
   patches = [
     # invalidates qml caches created from nix applications at different
     # store paths and disallows saving caches of bare qml files in the store.
