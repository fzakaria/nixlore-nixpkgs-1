From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gaphor: fix and standardize schema path
Date: Thu, 26 Jun 2025 08:47:28 +0000
Message-ID: <420165.patch.b8b941425ae6@nixpkgs.nixlore.dev>
In-Reply-To: <420165@nixpkgs.nixlore.dev>
References: <420165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420165/commits/b8b941425ae6b7d06d5fecf3cf998ca76923ceef
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gaphor/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ga/gaphor/package.nix b/pkgs/by-name/ga/gaphor/package.nix
index 65e7db2b43b6..eb05f1001a28 100644
--- a/pkgs/by-name/ga/gaphor/package.nix
+++ b/pkgs/by-name/ga/gaphor/package.nix
@@ -64,8 +64,12 @@ python3Packages.buildPythonApplication rec {
     install -Dm644 data/logos/gaphor-24x24.png $out/share/icons/hicolor/24x24/apps/org.gaphor.Gaphor.png
     install -Dm644 data/logos/gaphor-48x48.png $out/share/icons/hicolor/48x48/apps/org.gaphor.Gaphor.png
 
-    install -Dm644 gaphor/ui/installschemas/org.gaphor.Gaphor.gschema.xml -t $out/share/glib-2.0/schemas/
-    glib-compile-schemas $out/share/glib-2.0/schemas/
+    GSCHEMA_PATH=$out/share/gsettings-schemas/$name/glib-2.0/schemas
+    install -Dm644 gaphor/ui/installschemas/org.gaphor.Gaphor.gschema.xml -t $GSCHEMA_PATH
+    glib-compile-schemas $GSCHEMA_PATH
+    substituteInPlace $out/${python3Packages.python.sitePackages}/gaphor/settings.py \
+      --replace-fail 'Gio.SettingsSchemaSource.get_default()' \
+        "Gio.SettingsSchemaSource.new_from_directory('$GSCHEMA_PATH', Gio.SettingsSchemaSource.get_default(), False)"
 
     install -Dm644 data/org.gaphor.Gaphor.service -t $out/share/dbus-1/services/
     substituteInPlace $out/share/dbus-1/services/org.gaphor.Gaphor.service \
