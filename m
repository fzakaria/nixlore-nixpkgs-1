From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] modrinth-app: migrate to new darwin SDK pattern
Date: Fri, 15 Nov 2024 02:28:07 +0000
Message-ID: <356062.patch.8429eab972ee@nixpkgs.nixlore.dev>
In-Reply-To: <356062@nixpkgs.nixlore.dev>
References: <356062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356062/commits/8429eab972ee29c3ca16607178955b0dceaddd6d
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of https://github.com/NixOS/nixpkgs/issues/354146
---
 pkgs/by-name/mo/modrinth-app-unwrapped/package.nix | 12 +-----------
 1 file changed, 1 insertion(+), 11 deletions(-)

diff --git a/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix b/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
index 87a0a82532b1..bf51778e90e2 100644
--- a/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
+++ b/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
@@ -5,7 +5,6 @@
   rustPlatform,
   cacert,
   cargo-tauri_1,
-  darwin,
   desktop-file-utils,
   libsoup,
   nodejs,
@@ -57,16 +56,7 @@ rustPlatform.buildRustPackage rec {
     ++ lib.optionals stdenv.hostPlatform.isLinux [
       libsoup
       webkitgtk_4_0
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin (
-      with darwin.apple_sdk.frameworks;
-      [
-        AppKit
-        CoreServices
-        Security
-        WebKit
-      ]
-    );
+    ];
 
   env = {
     TURBO_BINARY_PATH = lib.getExe turbo;
