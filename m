From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qgnomeplatform: 0.8.4 -> 0.9.2
Date: Tue, 30 Jan 2024 15:29:15 +0000
Message-ID: <285018.patch.f9c33299607a@nixpkgs.nixlore.dev>
In-Reply-To: <285018@nixpkgs.nixlore.dev>
References: <285018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285018/commits/f9c33299607a76f5dc1d61f8c20821939d1dcb18
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hardcode-gsettings patch needed rework due to upstream refactoring; from
the code, it seems that at least part of it may still be necessary,
though I haven’t been able to reproduce the original issue in my own
config. Therefore erring on the side of leaving it in.

qt6-cursor-fix has been merged and appears to be in this release.

Worth noting that qgnomeplatform upstream indicates it is no longer
maintained, and that 0.9.2 is the final release.
---
 .../libraries/qgnomeplatform/default.nix      | 10 ++--
 .../qgnomeplatform/hardcode-gsettings.patch   | 34 ++++--------
 .../qgnomeplatform/qt6-cursor-fix.patch       | 53 -------------------
 3 files changed, 15 insertions(+), 82 deletions(-)
 delete mode 100644 pkgs/development/libraries/qgnomeplatform/qt6-cursor-fix.patch

diff --git a/pkgs/development/libraries/qgnomeplatform/default.nix b/pkgs/development/libraries/qgnomeplatform/default.nix
index 120621df9e62..ab52750af181 100644
--- a/pkgs/development/libraries/qgnomeplatform/default.nix
+++ b/pkgs/development/libraries/qgnomeplatform/default.nix
@@ -10,6 +10,7 @@
   glib,
   gtk3,
   qtbase,
+  qtquickcontrols2 ? null,
   qtwayland,
   replaceVars,
   gsettings-desktop-schemas,
@@ -18,13 +19,13 @@
 
 stdenv.mkDerivation rec {
   pname = "qgnomeplatform";
-  version = "0.8.4";
+  version = "0.9.2";
 
   src = fetchFromGitHub {
     owner = "FedoraQt";
     repo = "QGnomePlatform";
     rev = version;
-    sha256 = "sha256-DaIBtWmce+58OOhqFG5802c3EprBAtDXhjiSPIImoOM=";
+    sha256 = "sha256-8hq+JapJPWOjS7ICkWnCglS8udqQ0+w45ajyyxfBIME=";
   };
 
   patches = [
@@ -32,10 +33,6 @@ stdenv.mkDerivation rec {
     (replaceVars ./hardcode-gsettings.patch {
       gds_gsettings_path = glib.getSchemaPath gsettings-desktop-schemas;
     })
-
-    # Backport cursor fix for Qt6 apps
-    # Adjusted from https://github.com/FedoraQt/QGnomePlatform/pull/138
-    ./qt6-cursor-fix.patch
   ];
 
   nativeBuildInputs = [
@@ -51,6 +48,7 @@ stdenv.mkDerivation rec {
   ]
   ++ lib.optionals (!useQt6) [
     adwaita-qt
+    qtquickcontrols2
   ]
   ++ lib.optionals useQt6 [
     adwaita-qt6
diff --git a/pkgs/development/libraries/qgnomeplatform/hardcode-gsettings.patch b/pkgs/development/libraries/qgnomeplatform/hardcode-gsettings.patch
index 40f7f98f25c7..fd7546a1a1dc 100644
--- a/pkgs/development/libraries/qgnomeplatform/hardcode-gsettings.patch
+++ b/pkgs/development/libraries/qgnomeplatform/hardcode-gsettings.patch
@@ -1,25 +1,13 @@
-diff --git a/src/common/gnomesettings.cpp b/src/common/gnomesettings.cpp
-index 717cc9b..ee255ea 100644
---- a/src/common/gnomesettings.cpp
-+++ b/src/common/gnomesettings.cpp
-@@ -150,10 +150,18 @@ GnomeSettingsPrivate::GnomeSettingsPrivate(QObject *parent)
-     : GnomeSettings(parent)
-     , m_usePortal(checkUsePortalSupport())
-     , m_canUseFileChooserPortal(!m_usePortal)
--    , m_gnomeDesktopSettings(g_settings_new("org.gnome.desktop.wm.preferences"))
--    , m_settings(g_settings_new("org.gnome.desktop.interface"))
-     , m_fallbackFont(new QFont(QLatin1String("Sans"), 10))
+diff --git a/src/common/gsettingshintprovider.cpp b/src/common/gsettingshintprovider.cpp
+index ed71c56..1475df6 100644
+--- a/src/common/gsettingshintprovider.cpp
++++ b/src/common/gsettingshintprovider.cpp
+@@ -28,7 +28,7 @@ Q_LOGGING_CATEGORY(QGnomePlatformGSettingsHintProvider, "qt.qpa.qgnomeplatform.g
+ 
+ static GSettings *loadGSettingsSchema(const QString &schema)
  {
-+    g_autoptr(GSettingsSchemaSource) schemaSource = nullptr;
-+    g_autoptr(GSettingsSchema) gnomeDesktopSchema = nullptr;
-+    g_autoptr(GSettingsSchema) settingsSchema = nullptr;
-+
-+    schemaSource = g_settings_schema_source_new_from_directory("@gds_gsettings_path@", g_settings_schema_source_get_default(), true, nullptr);
-+    gnomeDesktopSchema = g_settings_schema_source_lookup(schemaSource, "org.gnome.desktop.wm.preferences", false);
-+    m_gnomeDesktopSettings = g_settings_new_full(gnomeDesktopSchema, nullptr, nullptr);
-+    settingsSchema = g_settings_schema_source_lookup(schemaSource, "org.gnome.desktop.interface", false);
-+    m_settings = g_settings_new_full(settingsSchema, nullptr, nullptr);
-+
-     gtk_init(nullptr, nullptr);
+-    GSettingsSchemaSource *source = g_settings_schema_source_get_default();
++    GSettingsSchemaSource *source = g_settings_schema_source_new_from_directory("@gds_gsettings_path@", g_settings_schema_source_get_default(), true, nullptr);
+     GSettingsSchema *gschema = nullptr;
  
-     // Set log handler to suppress false GtkDialog warnings
+     gschema = g_settings_schema_source_lookup(source, schema.toLatin1(), TRUE);
diff --git a/pkgs/development/libraries/qgnomeplatform/qt6-cursor-fix.patch b/pkgs/development/libraries/qgnomeplatform/qt6-cursor-fix.patch
deleted file mode 100644
index 40438aae33ed..000000000000
--- a/pkgs/development/libraries/qgnomeplatform/qt6-cursor-fix.patch
+++ /dev/null
@@ -1,53 +0,0 @@
-diff --git a/src/common/gnomesettings.cpp b/src/common/gnomesettings.cpp
-index 961f75d..d947eb2 100644
---- a/src/common/gnomesettings.cpp
-+++ b/src/common/gnomesettings.cpp
-@@ -210,7 +210,7 @@ GnomeSettingsPrivate::GnomeSettingsPrivate(QObject *parent)
-                                               QStringLiteral("SettingChanged"), this, SLOT(portalSettingChanged(QString,QString,QDBusVariant)));
-     }
- 
--    if (QGuiApplication::platformName() != QStringLiteral("xcb")) {
-+    if (true) {
-         cursorSizeChanged();
-         cursorThemeChanged();
-     }
-@@ -347,11 +347,11 @@ void GnomeSettingsPrivate::gsettingPropertyChanged(GSettings *settings, gchar *k
-     } else if (changedProperty == QStringLiteral("monospace-font-name")) {
-         gnomeSettings->fontChanged();
-     } else if (changedProperty == QStringLiteral("cursor-size")) {
--        if (QGuiApplication::platformName() != QStringLiteral("xcb")) {
-+        if (true) {
-             gnomeSettings->cursorSizeChanged();
-         }
-     } else if (changedProperty == QStringLiteral("cursor-theme")) {
--        if (QGuiApplication::platformName() != QStringLiteral("xcb")) {
-+        if (true) {
-             gnomeSettings->cursorThemeChanged();
-         }
-     // Org.gnome.wm.preferences
-@@ -393,13 +393,23 @@ void GnomeSettingsPrivate::cursorBlinkTimeChanged()
- void GnomeSettingsPrivate::cursorSizeChanged()
- {
-     int cursorSize = getSettingsProperty<int>(QStringLiteral("cursor-size"));
--    qputenv("XCURSOR_SIZE", QString::number(cursorSize).toUtf8());
-+    if (QGuiApplication::platformName() != QStringLiteral("xcb")) {
-+        qputenv("XCURSOR_SIZE", QString::number(cursorSize).toUtf8());
-+    }
-+#if QT_VERSION >= QT_VERSION_CHECK(6, 5, 0)
-+    m_hints[QPlatformTheme::MouseCursorSize] = QSize(cursorSize, cursorSize);
-+#endif
- }
- 
- void GnomeSettingsPrivate::cursorThemeChanged()
- {
-     const QString cursorTheme = getSettingsProperty<QString>(QStringLiteral("cursor-theme"));
--    qputenv("XCURSOR_THEME", cursorTheme.toUtf8());
-+    if (QGuiApplication::platformName() != QStringLiteral("xcb")) {
-+        qputenv("XCURSOR_THEME", cursorTheme.toUtf8());
-+    }
-+#if QT_VERSION >= QT_VERSION_CHECK(6, 5, 0)
-+    m_hints[QPlatformTheme::MouseCursorTheme] = cursorTheme;
-+#endif
- }
- 
- void GnomeSettingsPrivate::fontChanged()
