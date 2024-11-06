From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sqlpage: darwin sdk refactor
Date: Wed, 06 Nov 2024 21:14:23 +0000
Message-ID: <354086.patch.e1ad199c2b36@nixpkgs.nixlore.dev>
In-Reply-To: <354086@nixpkgs.nixlore.dev>
References: <354086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354086/commits/e1ad199c2b364a4a7ad1f3a19f87576ad38bea3a
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can inherit sdk from stdenv and don't need to declare the frameworks.
---
 pkgs/servers/sqlpage/default.nix | 16 ++++------------
 1 file changed, 4 insertions(+), 12 deletions(-)

diff --git a/pkgs/servers/sqlpage/default.nix b/pkgs/servers/sqlpage/default.nix
index 52944113b7aa..148cc8d944a8 100644
--- a/pkgs/servers/sqlpage/default.nix
+++ b/pkgs/servers/sqlpage/default.nix
@@ -5,8 +5,6 @@
   pkg-config,
   sqlite,
   zstd,
-  stdenv,
-  darwin,
   fetchurl,
 }:
 
@@ -82,16 +80,10 @@ rustPlatform.buildRustPackage rec {
     pkg-config
   ];
 
-  buildInputs =
-    [
-      sqlite
-      zstd
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      darwin.apple_sdk.frameworks.CoreFoundation
-      darwin.apple_sdk.frameworks.Security
-      darwin.apple_sdk.frameworks.SystemConfiguration
-    ];
+  buildInputs = [
+    sqlite
+    zstd
+  ];
 
   env = {
     ZSTD_SYS_USE_PKG_CONFIG = true;
