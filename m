From: "mksafavi" <mksafavi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tractor: init at 5.0.0
Date: Sun, 02 Feb 2025 11:12:10 +0000
Message-ID: <378784.patch.61c0142ea991@nixpkgs.nixlore.dev>
In-Reply-To: <378784@nixpkgs.nixlore.dev>
References: <378784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378784/commits/61c0142ea9913386dd66b8d0cf8c92aabc92cc9f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c0ed93298053b3bf28b8a834dd8c4730c9bf523d)
---
 .../tr/tractor/fix-gsettings-schema.patch     | 13 +++
 pkgs/by-name/tr/tractor/package.nix           | 93 +++++++++++++++++++
 2 files changed, 106 insertions(+)
 create mode 100644 pkgs/by-name/tr/tractor/fix-gsettings-schema.patch
 create mode 100644 pkgs/by-name/tr/tractor/package.nix

diff --git a/pkgs/by-name/tr/tractor/fix-gsettings-schema.patch b/pkgs/by-name/tr/tractor/fix-gsettings-schema.patch
new file mode 100644
index 000000000000..a6e5d056b812
--- /dev/null
+++ b/pkgs/by-name/tr/tractor/fix-gsettings-schema.patch
@@ -0,0 +1,13 @@
+diff --git a/src/tractor/db.py b/src/tractor/db.py
+index 6f39bc4..22fbdd2 100644
+--- a/src/tractor/db.py
++++ b/src/tractor/db.py
+@@ -15,7 +15,7 @@ def dconf() -> Gio.Settings:
+     """
+     schema = "org.tractor"
+     schemas = Gio.SettingsSchemaSource.get_default()
+-    if not Gio.SettingsSchemaSource.lookup(schemas, schema, False):
++    if not Gio.SettingsSchemaSource.lookup(schemas, schema, recursive=True):
+         gschema_dir = "/usr/share/glib-2.0/schemas/"
+         for directory in GLib.get_system_data_dirs():
+             gdir = f"{directory}/glib-2.0/schemas/"
diff --git a/pkgs/by-name/tr/tractor/package.nix b/pkgs/by-name/tr/tractor/package.nix
new file mode 100644
index 000000000000..71f0c8bfb47b
--- /dev/null
+++ b/pkgs/by-name/tr/tractor/package.nix
@@ -0,0 +1,93 @@
+{
+  lib,
+  fetchFromGitLab,
+  glib,
+  python3Packages,
+  gobject-introspection,
+  gsettings-desktop-schemas,
+  tor,
+  obfs4,
+  snowflake,
+  conjure-tor,
+  wrapGAppsHook4,
+  withObfs4 ? true,
+  withSnowflake ? true,
+  withConjure ? true,
+}:
+
+let
+  # This package should be updated together with pkgs/by-name/ca/carburetor/package.nix
+  version = "5.0.0";
+in
+python3Packages.buildPythonApplication {
+  pname = "tractor";
+  inherit version;
+
+  pyproject = true;
+
+  src = fetchFromGitLab {
+    domain = "framagit.org";
+    owner = "tractor";
+    repo = "tractor";
+    tag = version;
+    hash = "sha256-KyVL3dFofoi2TRtZo557X9P/RD16v94VuWdtdAskZk4=";
+  };
+
+  patches = [ ./fix-gsettings-schema.patch ];
+
+  nativeBuildInputs = [
+    glib
+    gobject-introspection
+    gsettings-desktop-schemas
+    wrapGAppsHook4
+  ];
+
+  propagatedBuildInputs =
+    [
+      tor
+    ]
+    ++ lib.optional withObfs4 obfs4
+    ++ lib.optional withSnowflake snowflake
+    ++ lib.optional withConjure conjure-tor;
+
+  dependencies = [
+    python3Packages.setuptools
+    python3Packages.fire
+    python3Packages.pygobject3
+    python3Packages.pysocks
+    python3Packages.stem
+  ];
+
+  postInstall =
+    ''
+      mkdir -p "$out/share/glib-2.0/schemas"
+      cp "$src/src/tractor/tractor.gschema.xml" "$out/share/glib-2.0/schemas"
+    ''
+    + lib.optionalString withObfs4 ''
+      substituteInPlace "$out/share/glib-2.0/schemas/tractor.gschema.xml" --replace-fail '/usr/bin/obfs4proxy' '${obfs4}/bin/lyrebird'
+    ''
+    + lib.optionalString withSnowflake ''
+      substituteInPlace "$out/share/glib-2.0/schemas/tractor.gschema.xml" --replace-fail '/usr/bin/snowflake-client' '${snowflake}/bin/client'
+    ''
+    + lib.optionalString withConjure ''
+      substituteInPlace "$out/share/glib-2.0/schemas/tractor.gschema.xml" --replace-fail '/usr/bin/conjure-client' '${conjure-tor}/bin/client'
+    ''
+    + ''
+      glib-compile-schemas "$out/share/glib-2.0/schemas"
+    '';
+
+  dontWrapGApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  meta = {
+    homepage = "https://framagit.org/tractor/tractor";
+    description = "Setup a proxy with Onion Routing via TOR and optionally obfs4proxy";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    mainProgram = "tractor";
+    maintainers = with lib.maintainers; [ mksafavi ];
+  };
+}
