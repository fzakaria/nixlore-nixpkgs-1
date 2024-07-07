From: "Honnip" <me@honnip.page>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gnomeExtensions.easyeffects-preset-selector: update the patch
Date: Sun, 07 Jul 2024 12:56:50 +0000
Message-ID: <325257.patch.c1a552a8e5a0@nixpkgs.nixlore.dev>
In-Reply-To: <325257@nixpkgs.nixlore.dev>
References: <325257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325257/commits/c1a552a8e5a026aae5210458489c9c4f6baa87a6
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...epresetselector_at_ulville.github.io.patch | 21 +++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/extensionOverridesPatches/eepresetselector_at_ulville.github.io.patch b/pkgs/desktops/gnome/extensions/extensionOverridesPatches/eepresetselector_at_ulville.github.io.patch
index 741084bd415c..55bb22beaa2a 100644
--- a/pkgs/desktops/gnome/extensions/extensionOverridesPatches/eepresetselector_at_ulville.github.io.patch
+++ b/pkgs/desktops/gnome/extensions/extensionOverridesPatches/eepresetselector_at_ulville.github.io.patch
@@ -1,6 +1,19 @@
 --- a/extension.js
 +++ b/extension.js
-@@ -339,9 +339,9 @@ const EEPSIndicator = GObject.registerClass(
+@@ -397,9 +397,9 @@
+                     // String (values are seperated by new line)
+                     keys = listKeyResponse.trim().split('\n');
+                 } else if (appType === 'native') {
+-                    const settings = new Gio.Settings({
+-                        schema_id: 'com.github.wwmm.easyeffects',
+-                    });
++                    const _schema_source = Gio.SettingsSchemaSource.new_from_directory('@easyeffects_gsettings_path@', Gio.SettingsSchemaSource.get_default(), true);
++                    const _schema = _schema_source.lookup('com.github.wwmm.easyeffects', false);
++                    const settings = new Gio.Settings({settings_schema: _schema});
+                     keys = settings.settings_schema.list_keys();
+                 }
+                 // If key names are invalid, try fallback
+@@ -432,9 +432,9 @@
                      _lastUsedInputPreset = _idata.trim().slice(1, -1);
                  } else if (appType === 'native') {
                      // Get last used presets
@@ -10,6 +23,6 @@
 +                    const _schema_source = Gio.SettingsSchemaSource.new_from_directory('@easyeffects_gsettings_path@', Gio.SettingsSchemaSource.get_default(), true);
 +                    const _schema = _schema_source.lookup('com.github.wwmm.easyeffects', false);
 +                    const settings = new Gio.Settings({settings_schema: _schema});
-                     _lastUsedOutputPreset = settings.get_string(
-                         'last-used-output-preset'
-                     );
+                     _lastUsedOutputPreset = settings.get_string(lastOutputKeyName);
+                     _lastUsedInputPreset = settings.get_string(lastInputKeyName);
+                 }
