From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/redmine: Use lib.mkEnableOption where possible
Date: Sun, 25 May 2025 00:09:11 +0000
Message-ID: <410671.patch.d97277f32132@nixpkgs.nixlore.dev>
In-Reply-To: <410671@nixpkgs.nixlore.dev>
References: <410671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410671/commits/d97277f32132f367d58449902befdffe6d88eb1f
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 nixos/modules/services/misc/redmine.nix | 42 +++++--------------------
 1 file changed, 7 insertions(+), 35 deletions(-)

diff --git a/nixos/modules/services/misc/redmine.nix b/nixos/modules/services/misc/redmine.nix
index 913eb3e4daec..8d25847edfd6 100644
--- a/nixos/modules/services/misc/redmine.nix
+++ b/nixos/modules/services/misc/redmine.nix
@@ -259,47 +259,19 @@ in
       };
 
       components = {
-        subversion = mkOption {
-          type = types.bool;
-          default = false;
-          description = "Subversion integration.";
-        };
+        subversion = lib.mkEnableOption "Subversion integration.";
 
-        mercurial = mkOption {
-          type = types.bool;
-          default = false;
-          description = "Mercurial integration.";
-        };
+        mercurial = lib.mkEnableOption "Mercurial integration.";
 
-        git = mkOption {
-          type = types.bool;
-          default = false;
-          description = "git integration.";
-        };
+        git = lib.mkEnableOption "git integration.";
 
-        cvs = mkOption {
-          type = types.bool;
-          default = false;
-          description = "cvs integration.";
-        };
+        cvs = lib.mkEnableOption "cvs integration.";
 
-        breezy = mkOption {
-          type = types.bool;
-          default = false;
-          description = "bazaar integration.";
-        };
+        breezy = lib.mkEnableOption "bazaar integration.";
 
-        imagemagick = mkOption {
-          type = types.bool;
-          default = false;
-          description = "Allows exporting Gant diagrams as PNG.";
-        };
+        imagemagick = lib.mkEnableOption "exporting Gant diagrams as PNG.";
 
-        ghostscript = mkOption {
-          type = types.bool;
-          default = false;
-          description = "Allows exporting Gant diagrams as PDF.";
-        };
+        ghostscript = lib.mkEnableOption "exporting Gant diagrams as PDF.";
 
         minimagick_font_path = mkOption {
           type = types.str;
