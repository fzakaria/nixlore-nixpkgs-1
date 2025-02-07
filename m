From: "Sandeep Patel" <96694484+sandptel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] ilia: init at 3.1
Date: Fri, 07 Feb 2025 08:02:22 +0000
Message-ID: <380024.patch.9ec978ffe95e@nixpkgs.nixlore.dev>
In-Reply-To: <380024@nixpkgs.nixlore.dev>
References: <380024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380024/commits/9ec978ffe95e97b497300b349ad5735956f3ed8f
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/il/ilia/package.nix | 52 ++++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/il/ilia/package.nix

diff --git a/pkgs/by-name/il/ilia/package.nix b/pkgs/by-name/il/ilia/package.nix
new file mode 100644
index 000000000000..f04f8279a5e7
--- /dev/null
+++ b/pkgs/by-name/il/ilia/package.nix
@@ -0,0 +1,52 @@
+{ pkg-config, libgee, ninja, gtk-layer-shell, lib, stdenv, makeWrapper, fetchgit
+, json-glib, gettext, fetchFromGitHub, gobject-introspection, intltool, gtk3
+, tinysparql, meson, vala, cmake, }:
+
+stdenv.mkDerivation {
+  pname = "ilia";
+  version = "3.1";
+
+  src = fetchFromGitHub {
+    owner = "regolith-linux";
+    repo = "ilia";
+    rev = "r3_1-ubuntu-jammy";
+    hash = "sha256-4MKVwaepLOaxHFSwiks5InDbKt+B/Q2c97mM5yHz4eU=";
+  };
+
+  buildInputs = [
+    makeWrapper
+    json-glib
+    gettext
+    gobject-introspection
+    intltool
+    gtk3
+    tinysparql
+    meson
+    vala
+    cmake
+    pkg-config
+    libgee
+    ninja
+    gtk-layer-shell
+  ];
+
+  installPhase = ''
+    mkdir -p $out/bin $out/share $out/share/glib-2.0/schemas
+    cp src/ilia $out/share
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    glib-compile-schemas --targetdir=$out/share/glib-2.0/schemas $src/data
+    makeWrapper $out/share/ilia $out/bin/ilia --set GSETTINGS_SCHEMA_DIR $out/share/gsettings-schemas/ilia-3.1/glib-2.0/schemas
+  '';
+
+  meta = {
+    description = "A GTK-based Desktop Executor";
+    homepage = "https://github.com/regolith-linux/ilia";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ sandptel ];
+    mainProgram = "ilia";
+    platforms = lib.platforms.all;
+  };
+}
