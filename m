From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6.qtdeclarative: add sigtool on Darwin
Date: Sun, 27 Apr 2025 06:08:28 +0000
Message-ID: <402215.patch.8ad8b9d65444@nixpkgs.nixlore.dev>
In-Reply-To: <402215@nixpkgs.nixlore.dev>
References: <402215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402215/commits/8ad8b9d65444c358b86bf75f73a036b3fd35bce4
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed since 6.9

(cherry picked from commit 5ee44006365d2b2f184eef6dd6a2ec64561d8a4a)
---
 .../libraries/qt-6/modules/qtdeclarative/default.nix         | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix b/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
index 98f59e94943f..8d678e64d9bb 100644
--- a/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
@@ -4,6 +4,7 @@
   qtlanguageserver,
   qtshadertools,
   openssl,
+  darwin,
   stdenv,
   lib,
   pkgsBuildBuild,
@@ -21,6 +22,10 @@ qtModule {
   ];
   strictDeps = true;
 
+  nativeBuildInputs = lib.optionals stdenv.isDarwin [
+    darwin.sigtool
+  ];
+
   patches =
     [
       # prevent headaches from stale qmlcache data
