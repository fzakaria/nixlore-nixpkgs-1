From: "Lily Ballard" <lily@ballards.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nixos/dconf: fix option examples
Date: Fri, 04 Jul 2025 03:54:51 +0000
Message-ID: <422272.patch.135273f9f0bc@nixpkgs.nixlore.dev>
In-Reply-To: <422272@nixpkgs.nixlore.dev>
References: <422272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422272/commits/135273f9f0bcc6923e60976d5084783613133453
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `example` key of a couple of options didn't evaluate, and this went
unnoticed as this option wasn't part of generated documentation before.
---
 nixos/modules/programs/dconf.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/dconf.nix b/nixos/modules/programs/dconf.nix
index 767a0bf9632f..c8bd55a4ecb4 100644
--- a/nixos/modules/programs/dconf.nix
+++ b/nixos/modules/programs/dconf.nix
@@ -122,7 +122,7 @@ let
           type = attrs;
           default = { };
           description = "An attrset used to generate dconf keyfile.";
-          example = literalExpression ''
+          example = lib.literalExpression ''
             with lib.gvariant;
             {
               "com/raggesilver/BlackBox" = {
@@ -139,7 +139,7 @@ let
             A list of dconf keys to be lockdown. This doesn't take effect if `lockAll`
             is set.
           '';
-          example = literalExpression ''
+          example = lib.literalExpression ''
             [ "/org/gnome/desktop/background/picture-uri" ]
           '';
         };
