From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] delineate: init at 0.1.0
Date: Sun, 02 Feb 2025 17:16:28 +0000
Message-ID: <378882.patch.3df1bef9a3d7@nixpkgs.nixlore.dev>
In-Reply-To: <378882@nixpkgs.nixlore.dev>
References: <378882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378882/commits/3df1bef9a3d770717e24acecdc7681e747023ef9
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/delineate/graphview-dir.patch | 13 +++
 pkgs/by-name/de/delineate/package.nix         | 99 +++++++++++++++++++
 2 files changed, 112 insertions(+)
 create mode 100644 pkgs/by-name/de/delineate/graphview-dir.patch
 create mode 100644 pkgs/by-name/de/delineate/package.nix

diff --git a/pkgs/by-name/de/delineate/graphview-dir.patch b/pkgs/by-name/de/delineate/graphview-dir.patch
new file mode 100644
index 000000000000..3a6eaa774290
--- /dev/null
+++ b/pkgs/by-name/de/delineate/graphview-dir.patch
@@ -0,0 +1,13 @@
+diff --git a/meson.build b/meson.build
+index 616ccff..d32b4c5 100644
+--- a/meson.build
++++ b/meson.build
+@@ -29,7 +29,7 @@ version = meson.project_version()
+ prefix = get_option('prefix')
+ bindir = prefix / get_option('bindir')
+ localedir = prefix / get_option('localedir')
+-graphviewsrcdir = prefix / 'src/delineate/graph_view'
++graphviewsrcdir = prefix / 'opt/delineate/graph_view'
+
+ datadir = prefix / get_option('datadir')
+ pkgdatadir = datadir / meson.project_name()
diff --git a/pkgs/by-name/de/delineate/package.nix b/pkgs/by-name/de/delineate/package.nix
new file mode 100644
index 000000000000..9d1d86d63b7f
--- /dev/null
+++ b/pkgs/by-name/de/delineate/package.nix
@@ -0,0 +1,99 @@
+{
+  appstream,
+  buildNpmPackage,
+  cargo,
+  cmake,
+  desktop-file-utils,
+  fetchFromGitHub,
+  gtk4,
+  gtksourceview5,
+  lib,
+  libadwaita,
+  meson,
+  ninja,
+  nix-update-script,
+  pkg-config,
+  rustPlatform,
+  rustc,
+  stdenv,
+  webkitgtk_6_0,
+  wrapGAppsHook4,
+}:
+let
+  d3-graphviz = buildNpmPackage rec {
+    pname = "d3-graphviz";
+    version = "5.6.0";
+
+    src = fetchFromGitHub {
+      owner = "magjac";
+      repo = "d3-graphviz";
+      tag = "v${version}";
+      hash = "sha256-MZhAzR6+GIBTsLPJq5NqaEPHjiBMgYBJ0hFbDPNPgFk=";
+    };
+
+    npmDepsHash = "sha256-J1kptumP/8UoiYDM+AJOYUne0OSkMXCTAXW3ZmavU4E=";
+
+    # keep the devDependencies, as Delineate imports d3 via node_modules
+    # https://github.com/SeaDve/Delineate/blob/v0.1.0/data/graph_view/index.html#L10-L11
+    npmPruneFlags = "--include=dev";
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "delineate";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "SeaDve";
+    repo = "Delineate";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-dFGh7clxc6UxQRTsNKrggWDvL3CPmzJmrvO1jqMVoTg=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) src;
+    hash = "sha256-RtQnpbjULtnvlc71L4KIKPES0WRSY2GoaIwt8UvlYOA=";
+  };
+
+  patches = [
+    ./graphview-dir.patch
+  ];
+
+  nativeBuildInputs = [
+    cargo
+    cmake
+    desktop-file-utils
+    gtk4
+    meson
+    ninja
+    pkg-config
+    rustPlatform.bindgenHook
+    rustPlatform.cargoSetupHook
+    rustc
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    appstream
+    gtksourceview5
+    libadwaita
+    webkitgtk_6_0
+  ];
+
+  dontUseCmakeConfigure = true;
+
+  postInstall = ''
+    ln -s ${d3-graphviz}/lib/node_modules/d3-graphviz $out/opt/delineate/graph_view/d3-graphviz
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "View and edit graphs";
+    homepage = "https://github.com/SeaDve/Delineate";
+    changelog = "https://github.com/SeaDve/Delineate/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.nekowinston ];
+    platforms = lib.platforms.linux;
+    mainProgram = "delineate";
+  };
+})
