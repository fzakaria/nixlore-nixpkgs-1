From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vimPlugins.vim-clap: clean up darwin
Date: Mon, 10 Feb 2025 18:32:40 +0000
Message-ID: <380965.patch.bd21b765cc08@nixpkgs.nixlore.dev>
In-Reply-To: <380965@nixpkgs.nixlore.dev>
References: <380965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380965/commits/bd21b765cc0865b50d80ee759f906042a022f55a
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Included in stdenv, don't need to provide.
---
 .../plugins/non-generated/vim-clap/default.nix   | 16 ++++------------
 1 file changed, 4 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/vim-clap/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/vim-clap/default.nix
index 1f19020e5b1e..4a9e6b976819 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/vim-clap/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/vim-clap/default.nix
@@ -6,8 +6,6 @@
   pkg-config,
   libgit2,
   zlib,
-  stdenv,
-  darwin,
   vimUtils,
   nix-update-script,
 }:
@@ -51,16 +49,10 @@ let
       })
     ];
 
-    buildInputs =
-      [
-        libgit2
-        zlib
-      ]
-      ++ lib.optionals stdenv.hostPlatform.isDarwin [
-        darwin.apple_sdk.frameworks.AppKit
-        darwin.apple_sdk.frameworks.CoreServices
-        darwin.apple_sdk.frameworks.SystemConfiguration
-      ];
+    buildInputs = [
+      libgit2
+      zlib
+    ];
   };
 in
 
