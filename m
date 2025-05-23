From: "Matija Obid" <matija.obid@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] g-golf: init at 0.8.7
Date: Fri, 23 May 2025 17:09:25 +0000
Message-ID: <410234.patch.91aa338ee763@nixpkgs.nixlore.dev>
In-Reply-To: <410234@nixpkgs.nixlore.dev>
References: <410234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410234/commits/91aa338ee76348536ba8ad90def0a9353433c766
X-GitHub-Login: mobid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../g-/g-golf-gtk-4-examples/package.nix      | 93 +++++++++++++++++++
 pkgs/by-name/g-/g-golf/package.nix            | 77 +++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +
 3 files changed, 174 insertions(+)
 create mode 100644 pkgs/by-name/g-/g-golf-gtk-4-examples/package.nix
 create mode 100644 pkgs/by-name/g-/g-golf/package.nix

diff --git a/pkgs/by-name/g-/g-golf-gtk-4-examples/package.nix b/pkgs/by-name/g-/g-golf-gtk-4-examples/package.nix
new file mode 100644
index 000000000000..7db004486922
--- /dev/null
+++ b/pkgs/by-name/g-/g-golf-gtk-4-examples/package.nix
@@ -0,0 +1,93 @@
+{
+  stdenv,
+  lib,
+  makeWrapper,
+  wrapGAppsHook4,
+  pkg-config,
+  guile,
+  guile-cairo-unstable,
+  glib,
+  gobject-introspection,
+  gtk4,
+  which,
+  adwaita-icon-theme,
+  libadwaita,
+  g-golf,
+  texinfo,
+  g-golf-adw-1-examples,
+  useLibadwaita ? false,
+}:
+stdenv.mkDerivation (finalAttrs: {
+
+  inherit (g-golf) version src;
+
+  pname = "g-golf-${finalAttrs.variant}-examples";
+
+  variant = if useLibadwaita then "adw-1" else "gtk-4";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    which
+    texinfo
+    makeWrapper
+    wrapGAppsHook4
+    glib
+    gobject-introspection
+  ]
+  ++ lib.optionals useLibadwaita [ libadwaita ];
+
+  buildInputs = [
+    guile
+    g-golf
+    guile-cairo-unstable
+    gobject-introspection
+    gtk4
+    adwaita-icon-theme
+  ];
+
+  propagatedBuildInputs = [
+    gobject-introspection
+    gtk4
+  ]
+  ++ lib.optionals useLibadwaita [ libadwaita ];
+
+  sourceRoot = "g-golf-${finalAttrs.version}/examples/${finalAttrs.variant}/${
+    if useLibadwaita then "demo" else "demos"
+  }";
+
+  postBuild =
+    if useLibadwaita then "glib-compile-resources --target g-resources g-resources.xml" else "";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/share/doc/g-golf/examples
+    cp -rf .. $out/share/doc/g-golf/examples/
+
+    find $out/share -type f -executable | while read file; do
+      name=g-golf-${finalAttrs.variant}-$(basename $file)
+      makeWrapper $file $out/bin/$name \
+        --chdir $(dirname $file) \
+        --prefix PATH : "${guile}/bin" \
+        --prefix GUILE_LOAD_PATH : "$GUILE_LOAD_PATH" \
+        --prefix GUILE_LOAD_COMPILED_PATH : "$GUILE_LOAD_COMPILED_PATH" \
+        --prefix LD_LIBRARY_PATH : "${g-golf}/lib:${guile-cairo-unstable}/lib" \
+        --set GUILE_AUTO_COMPILE 0
+    done
+
+    runHook postInstall
+  '';
+
+  passthru.tests = { inherit g-golf-adw-1-examples; };
+
+  meta = {
+    description = "G-Golf ${finalAttrs.variant} examples";
+    homepage = "https://www.gnu.org/software/g-golf/";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [ mobid ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/g-/g-golf/package.nix b/pkgs/by-name/g-/g-golf/package.nix
new file mode 100644
index 000000000000..2872501bff92
--- /dev/null
+++ b/pkgs/by-name/g-/g-golf/package.nix
@@ -0,0 +1,77 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  pkg-config,
+  texinfo,
+  guile,
+  guile-lib,
+  gobject-introspection,
+  glib,
+  xvfb-run,
+  gtk3,
+  gtk4,
+}:
+stdenv.mkDerivation (finalAttrs: {
+
+  pname = "g-golf";
+  version = "0.8.7";
+
+  src = fetchurl {
+    url = "mirror://gnu/g-golf/g-golf-${finalAttrs.version}.tar.gz";
+    hash = "sha256-shv8mSLGQdclu4KZoACiOo41U3sc7kN+dKQF3HZJNII=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+  doCheck = true;
+  makeFlags = [ "GUILE_AUTO_COMPILE=0" ];
+
+  nativeBuildInputs = [
+    pkg-config
+    texinfo
+    guile
+    guile-lib
+  ];
+
+  buildInputs = [
+    guile
+    gtk3
+    glib
+  ];
+
+  nativeCheckInputs = [
+    gobject-introspection
+    xvfb-run
+  ];
+
+  postPatch = ''
+    sed -i 's|libgirepository-1.0|${gobject-introspection}/lib/libgirepository-1.0.so|' g-golf/init.scm
+    sed -i "s|libglib-2.0|${glib.out}/lib/libglib-2.0.so|" g-golf/init.scm
+    sed -i "s|libgobject-2.0|${glib.out}/lib/libgobject-2.0.so|" g-golf/init.scm
+
+    # In build environment, There is no /dev/tty
+    sed -i "s|/dev/tty|/dev/null|g" test-suite/tests/gobject.scm
+
+    sed -i "s|SITEDIR=.*$|SITEDIR="$out/${guile.siteDir}"|" configure
+    sed -i "s|SITECCACHEDIR=.*$|SITECCACHEDIR="$out/${guile.siteCcacheDir}"|" configure
+  '';
+
+  checkPhase = ''
+    runHook preCheck
+    xvfb-run make check
+    runHook postCheck
+  '';
+
+  postFixup = ''
+    sed -i "s|(dynamic-link \"libg-golf\")|(dynamic-link \"$out/lib/libg-golf\")|" $out/${guile.siteDir}/g-golf/init.scm
+  '';
+
+  meta = {
+    description = "Guile Object Library for GNOME";
+    homepage = "https://www.gnu.org/software/g-golf/";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [ mobid ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8f1d8a0ce349..99d2d5b6c79b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2305,6 +2305,10 @@ with pkgs;
 
   uniscribe = callPackage ../tools/text/uniscribe { };
 
+  g-golf-adw-1-examples = callPackage ../by-name/g-/g-golf-gtk-4-examples/package.nix {
+    useLibadwaita = true;
+  };
+
   inherit (callPackages ../tools/filesystems/garage { })
     garage
     garage_1
