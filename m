From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] cargo-tauri: migrate test app to new darwin SDK pattern
Date: Sat, 16 Nov 2024 23:21:23 +0000
Message-ID: <356597.patch.61f09810d834@nixpkgs.nixlore.dev>
In-Reply-To: <356597@nixpkgs.nixlore.dev>
References: <356597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356597/commits/61f09810d834f2d9e6cae10bcb64caa69cdd43ee
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #354146

(cherry picked from commit b93ac6fea92aba94d25e8c630aaa4a3797e75d54)
---
 pkgs/by-name/ca/cargo-tauri/test-app.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-tauri/test-app.nix b/pkgs/by-name/ca/cargo-tauri/test-app.nix
index 0536ed1912a6..fa051a0246ca 100644
--- a/pkgs/by-name/ca/cargo-tauri/test-app.nix
+++ b/pkgs/by-name/ca/cargo-tauri/test-app.nix
@@ -3,7 +3,6 @@
   stdenv,
   rustPlatform,
   cargo-tauri,
-  darwin,
   glib-networking,
   libayatana-appindicator,
   nodejs,
@@ -55,9 +54,6 @@ rustPlatform.buildRustPackage rec {
       glib-networking
       libayatana-appindicator
       webkitgtk_4_1
-    ]
-    ++ lib.optionals stdenv.isDarwin [
-      darwin.apple_sdk.frameworks.WebKit
     ];
 
   buildAndTestSubdir = "examples/api/src-tauri";
