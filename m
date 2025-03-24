From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] lib.filesystem: remove dead `let`-bindings
Date: Mon, 24 Mar 2025 18:03:48 +0000
Message-ID: <392800.patch.325b3755f51e@nixpkgs.nixlore.dev>
In-Reply-To: <392800@nixpkgs.nixlore.dev>
References: <392800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392800/commits/325b3755f51e35adae84602c7a0baa7a473d2ed3
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found by `deadnix` 🖤
---
 lib/filesystem.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/lib/filesystem.nix b/lib/filesystem.nix
index 620ab54024dc..5dfdde85b9d2 100644
--- a/lib/filesystem.nix
+++ b/lib/filesystem.nix
@@ -12,11 +12,6 @@ let
     toString
     ;
 
-  inherit (lib.attrsets)
-    mapAttrs'
-    filterAttrs
-    ;
-
   inherit (lib.filesystem)
     pathIsDirectory
     pathIsRegularFile
@@ -26,7 +21,6 @@ let
 
   inherit (lib.strings)
     hasSuffix
-    removeSuffix
     ;
 in
 
