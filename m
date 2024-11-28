From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/18] lib.filesystem: remove dead `let`-bindings
Date: Thu, 28 Nov 2024 21:56:06 +0000
Message-ID: <359984.patch.b377da6ef8f4@nixpkgs.nixlore.dev>
In-Reply-To: <359984@nixpkgs.nixlore.dev>
References: <359984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359984/commits/b377da6ef8f45e44fc88d6a8dc360ba60b05d63a
X-GitHub-Login: nicoonoclaste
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
 
