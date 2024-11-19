From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doc/tauri: use new darwin SDK pattern in example
Date: Tue, 19 Nov 2024 03:54:10 +0000
Message-ID: <357148.patch.81d4b87c3a82@nixpkgs.nixlore.dev>
In-Reply-To: <357148@nixpkgs.nixlore.dev>
References: <357148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357148/commits/81d4b87c3a82bf75ecce7a29ed46c0984567e165
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of https://github.com/NixOS/nixpkgs/issues/354146
---
 doc/hooks/tauri.section.md | 12 +-----------
 1 file changed, 1 insertion(+), 11 deletions(-)

diff --git a/doc/hooks/tauri.section.md b/doc/hooks/tauri.section.md
index db8d36739a7b..3fad872e4306 100644
--- a/doc/hooks/tauri.section.md
+++ b/doc/hooks/tauri.section.md
@@ -14,7 +14,6 @@ In Nixpkgs, `cargo-tauri.hook` overrides the default build and install phases.
   rustPlatform,
   fetchNpmDeps,
   cargo-tauri,
-  darwin,
   glib-networking,
   nodejs,
   npmHooks,
@@ -54,16 +53,7 @@ rustPlatform.buildRustPackage rec {
     ++ lib.optionals stdenv.hostPlatform.isLinux [
       glib-networking # Most Tauri apps need networking
       webkitgtk_4_1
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
 
   # Set our Tauri source directory
   cargoRoot = "src-tauri";
