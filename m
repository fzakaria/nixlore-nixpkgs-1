From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/foot: allow specifying the theme as a path to a file
Date: Sat, 31 Aug 2024 14:27:00 +0000
Message-ID: <338636.patch.765eb5cc3d29@nixpkgs.nixlore.dev>
In-Reply-To: <338636@nixpkgs.nixlore.dev>
References: <338636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338636/commits/765eb5cc3d29040ed76b572919182ed13ce5fe0b
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is somewhat convenient if you have a theme from an alternate source
and keeps the API the same as the shortcut we provide for bundled
themes.
---
 nixos/modules/programs/foot/default.nix | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/programs/foot/default.nix b/nixos/modules/programs/foot/default.nix
index 869d4fe16522..fe9391eea605 100644
--- a/nixos/modules/programs/foot/default.nix
+++ b/nixos/modules/programs/foot/default.nix
@@ -49,10 +49,19 @@ in
     };
 
     theme = lib.mkOption {
-      type = with lib.types; nullOr str;
+      type =
+        with lib.types;
+        nullOr (oneOf [
+          path
+          str
+        ]);
       default = null;
       description = ''
-        Theme name. Check <https://codeberg.org/dnkl/foot/src/branch/master/themes> for available themes.
+        Theme to use for foot. This can be either a theme config file to include
+        (given as a path) or the name of one of the themes bundled with foot
+        (given as a plain string).
+        See <https://codeberg.org/dnkl/foot/src/branch/master/themes> for a
+        full list of available themes.
       '';
       example = "aeroroot";
     };
@@ -76,9 +85,12 @@ in
       etc."xdg/foot/foot.ini".source = settingsFormat.generate "foot.ini" cfg.settings;
     };
     programs = {
-      foot.settings.main.include = lib.optionals (cfg.theme != null) [
-        "${cfg.package.themes}/share/foot/themes/${cfg.theme}"
-      ];
+      foot.settings.main.include = lib.mkIf (cfg.theme != null) (
+        if lib.hasPrefix "/" (toString cfg.theme) then
+          "${cfg.theme}"
+        else
+          "${cfg.package.themes}/share/foot/themes/${cfg.theme}"
+      );
       # https://codeberg.org/dnkl/foot/wiki#user-content-shell-integration
       bash.interactiveShellInit = lib.mkIf cfg.enableBashIntegration ". ${./bashrc} # enable shell integration for foot terminal";
       fish.interactiveShellInit = lib.mkIf cfg.enableFishIntegration "source ${./config.fish} # enable shell integration for foot terminal";
