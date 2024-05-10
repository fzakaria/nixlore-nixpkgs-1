From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/76] regreet: add options for controlling theming
Date: Fri, 10 May 2024 23:53:15 +0000
Message-ID: <310701.patch.e38efb242ff0@nixpkgs.nixlore.dev>
In-Reply-To: <310701@nixpkgs.nixlore.dev>
References: <310701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310701/commits/e38efb242ff04a4760d94faa8f47acb6b597b532
X-GitHub-Login: bwkam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/regreet.nix | 87 ++++++++++++++++++++++++++++++
 1 file changed, 87 insertions(+)

diff --git a/nixos/modules/programs/regreet.nix b/nixos/modules/programs/regreet.nix
index 0db1f59e5912..cec3e0bf5046 100644
--- a/nixos/modules/programs/regreet.nix
+++ b/nixos/modules/programs/regreet.nix
@@ -58,9 +58,96 @@ in
         modifiable properties.
       '';
     };
+
+    theme = {
+      package = lib.mkPackageOption pkgs "gnome-themes-extra" { } // {
+        description = ''
+          The package that provides the theme given in the name option.
+        '';
+      };
+
+      name = lib.mkOption {
+        type = lib.types.str;
+        default = "Adwaita";
+        description = ''
+          Name of the theme to use for regreet.
+        '';
+      };
+    };
+
+    iconTheme = {
+      package = lib.mkPackageOption pkgs "adwaita-icon-theme" { } // {
+        description = ''
+          The package that provides the icon theme given in the name option.
+        '';
+      };
+
+      name = lib.mkOption {
+        type = lib.types.str;
+        default = "Adwaita";
+        description = ''
+          Name of the icon theme to use for regreet.
+        '';
+      };
+    };
+
+    font = {
+      package = lib.mkPackageOption pkgs "cantarell-fonts" { } // {
+        description = ''
+          The package that provides the font given in the name option.
+        '';
+      };
+
+      name = lib.mkOption {
+        type = lib.types.str;
+        default = "Cantarell";
+        description = ''
+          Name of the font to use for regreet.
+        '';
+      };
+
+      size = lib.mkOption {
+        type = lib.types.ints.positive;
+        default = 16;
+        description = ''
+          Size of the font to use for regreet.
+        '';
+      };
+    };
+
+    cursorTheme = {
+      package = lib.mkPackageOption pkgs "adwaita-icon-theme" { } // {
+        description = ''
+          The package that provides the cursor theme given in the name option.
+        '';
+      };
+
+      name = lib.mkOption {
+        type = lib.types.str;
+        default = "Adwaita";
+        description = ''
+          Name of the cursor theme to use for regreet.
+        '';
+      };
+    };
   };
 
   config = lib.mkIf cfg.enable {
+    environment.systemPackages = [
+      cfg.theme.package
+      cfg.iconTheme.package
+      cfg.cursorTheme.package
+    ];
+
+    fonts.packages = [ cfg.font.package ];
+
+    programs.regreet.settings = {
+      cursor_theme_name = cfg.cursorTheme.name;
+      font_name = "${cfg.font.name} ${toString cfg.font.size}";
+      icon_theme_name = cfg.iconTheme.name;
+      theme_name = cfg.theme.name;
+    };
+
     services.greetd = {
       enable = lib.mkDefault true;
       settings.default_session.command = lib.mkDefault "${pkgs.dbus}/bin/dbus-run-session ${lib.getExe pkgs.cage} ${lib.escapeShellArgs cfg.cageArgs} -- ${lib.getExe cfg.package}";
