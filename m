From: "Spencer Balogh" <spbalogh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] regreet - use lib.mkDefault for GTK theme options
Date: Mon, 19 Aug 2024 19:35:15 +0000
Message-ID: <335889.patch.f1aa213bdc41@nixpkgs.nixlore.dev>
In-Reply-To: <335889@nixpkgs.nixlore.dev>
References: <335889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335889/commits/f1aa213bdc4130141a54497030aa264b5456bff7
X-GitHub-Login: hyperparabolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These were added in ab65220a1af24cc46a67021e624fce3f4c87ebfa and
5ee778d42408dac493338b2e5e761443c88d5ae7. Nice to have an explicit
config, but it breaks configs that already set a TOML config via
programs.regreet.settings.GTK directly due to new defaults without
setting a priority.
---
 nixos/modules/programs/regreet.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/programs/regreet.nix b/nixos/modules/programs/regreet.nix
index 1f83f610dbf1..aec3b08ed859 100644
--- a/nixos/modules/programs/regreet.nix
+++ b/nixos/modules/programs/regreet.nix
@@ -142,10 +142,10 @@ in
     fonts.packages = [ cfg.font.package ];
 
     programs.regreet.settings.GTK = {
-      cursor_theme_name = cfg.cursorTheme.name;
-      font_name = "${cfg.font.name} ${toString cfg.font.size}";
-      icon_theme_name = cfg.iconTheme.name;
-      theme_name = cfg.theme.name;
+      cursor_theme_name = lib.mkDefault cfg.cursorTheme.name;
+      font_name = lib.mkDefault "${cfg.font.name} ${toString cfg.font.size}";
+      icon_theme_name = lib.mkDefault cfg.iconTheme.name;
+      theme_name = lib.mkDefault cfg.theme.name;
     };
 
     services.greetd = {
