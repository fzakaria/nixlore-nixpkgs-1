From: "traxys" <quentin+dev@familleboyer.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/dconf: Fix literalExpression values
Date: Sun, 14 Jan 2024 18:25:20 +0000
Message-ID: <280989.patch.e1c2b2caaeaa@nixpkgs.nixlore.dev>
In-Reply-To: <280989@nixpkgs.nixlore.dev>
References: <280989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280989/commits/e1c2b2caaeaa98c5d1f4bf020063e975a01c9e02
X-GitHub-Login: traxys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/dconf.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/dconf.nix b/nixos/modules/programs/dconf.nix
index cf53658c4fad..7d34fcb20295 100644
--- a/nixos/modules/programs/dconf.nix
+++ b/nixos/modules/programs/dconf.nix
@@ -99,7 +99,7 @@ let
         type = attrs;
         default = { };
         description = lib.mdDoc "An attrset used to generate dconf keyfile.";
-        example = literalExpression ''
+        example = lib.literalExpression ''
           with lib.gvariant;
           {
             "com/raggesilver/BlackBox" = {
@@ -116,7 +116,7 @@ let
           A list of dconf keys to be lockdown. This doesn't take effect if `lockAll`
           is set.
         '';
-        example = literalExpression ''
+        example = lib.literalExpression ''
           [ "/org/gnome/desktop/background/picture-uri" ]
         '';
       };
