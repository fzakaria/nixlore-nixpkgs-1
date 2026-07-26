From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/qt: `qt.platformTheme = "gtk2";` breaks qt6 programs (`pcmanfm-qt`, `telegram-desktop` and `keepassxc`) in a pure wayland environment
Date: Sun, 26 Jul 2026 18:45:32 +0000
Message-ID: <342115.c5084878545@nixpkgs.nixlore.dev>
In-Reply-To: <342115@nixpkgs.nixlore.dev>
References: <342115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342115#issuecomment-5084878545
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have since stopped using qt6gtk2 and moved to the built-in platform themes/style plugins instead. The problem is that qt5base has a builtin plugin for gtk2, and qt6base has one for gtk3. 

This is my hack to make it work. I basically set both `QT_QPA_PLATFORMTHEME` and `QT_STYLE_OVERRIDE` to `gtk3`, and force the qt5 plugin to also activate if `QT_QPA_PLATFORM_THEME` is gtk3.

HM config:
```nix
{pkgs, ...}:
{
  home.sessionVariables = {
    # Required for qt5, for some reason.
    QT_STYLE_OVERRIDE = "gtk3";
  };
  qt = {
    enable = true;
    platformTheme = {
      name = "gtk3";
      package = [
        (pkgs.libsForQt5.qtstyleplugins.overrideAttrs (old: {
          # Make qtstyleplugins' gtk2 platform theme activate if QT_QPA_PLATFORMTHEME=gtk3
          patches = (old.patches or []) ++ [./qtstyleplugins-gtk3-key.patch];
        }))
        pkgs.qt5.qtbase
        pkgs.qt6.qtbase
      ];
    };
  };
}
```

And the patch:
```diff
diff --git a/src/plugins/platformthemes/gtk2/gtk2.json b/src/plugins/platformthemes/gtk2/gtk2.json
index 86dd8e5..178db4b 100644
--- a/src/plugins/platformthemes/gtk2/gtk2.json
+++ b/src/plugins/platformthemes/gtk2/gtk2.json
@@ -1,3 +1,3 @@
 {
-    "Keys": [ "gtk2" ]
+    "Keys": [ "gtk2", "gtk3" ]
 }
diff --git a/src/plugins/styles/gtk2/gtk2.json b/src/plugins/styles/gtk2/gtk2.json
index 86dd8e5..178db4b 100644
--- a/src/plugins/styles/gtk2/gtk2.json
+++ b/src/plugins/styles/gtk2/gtk2.json
@@ -1,3 +1,3 @@
 {
-    "Keys": [ "gtk2" ]
+    "Keys": [ "gtk2", "gtk3" ]
 }
diff --git a/src/plugins/styles/gtk2/plugin.cpp b/src/plugins/styles/gtk2/plugin.cpp
index cfd73a3..8aeeac9 100644
--- a/src/plugins/styles/gtk2/plugin.cpp
+++ b/src/plugins/styles/gtk2/plugin.cpp
@@ -47,7 +47,7 @@ public:
 
 QStyle *QGtk2StylePlugin::create(const QString &key)
 {
-    if (key == "gtk2")
+    if (key == "gtk2" || key == "gtk3")
         return new QGtkStyle;
     return 0;
 }
```

Qt5 and qt6 apps both look okay with my gtk materia-theme.

Works nicely so far, haven't thought about it in a while lol.
