From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clapgrep: init at 1.3.1 (#360741)
Date: Thu, 12 Dec 2024 07:01:34 +0000
Message-ID: <364493.patch.40a4f22717dc@nixpkgs.nixlore.dev>
In-Reply-To: <364493@nixpkgs.nixlore.dev>
References: <364493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364493/commits/40a4f22717dc5f0c675367c885868fde73074ba5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 027b2935ca165874939c289dbc73c3857b745128)
---
 pkgs/by-name/cl/clapgrep/package.nix | 73 ++++++++++++++++++++++++++++
 1 file changed, 73 insertions(+)
 create mode 100644 pkgs/by-name/cl/clapgrep/package.nix

diff --git a/pkgs/by-name/cl/clapgrep/package.nix b/pkgs/by-name/cl/clapgrep/package.nix
new file mode 100644
index 000000000000..06b6ea3f6986
--- /dev/null
+++ b/pkgs/by-name/cl/clapgrep/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+
+  wrapGAppsHook4,
+  pkg-config,
+  blueprint-compiler,
+
+  gtk4,
+  libadwaita,
+  glib,
+
+  nix-update-script,
+}:
+let
+  version = "1.3.1";
+  appid = "de.leopoldluley.Clapgrep";
+in
+rustPlatform.buildRustPackage {
+  pname = "clapgrep";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "luleyleo";
+    repo = "clapgrep";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-MYV8MrCIpa8eqp2iCLTNLZrVQOyGsMEGqlnEF43fyls=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-tpWv8CznTxoAgOf0mb99peqUTQSfv+16dAmX8n7XVDQ=";
+
+  nativeBuildInputs = [
+    wrapGAppsHook4
+    pkg-config
+    blueprint-compiler
+  ];
+
+  buildInputs = [
+    gtk4
+    libadwaita
+    glib
+  ];
+
+  env.APP_ID = appid;
+
+  # see Justfile
+  postInstall = ''
+    mv $out/bin/clapgrep-gnome $out/bin/clapgrep
+    install -D assets/${appid}.desktop -t $out/share/applications
+    install -D assets/${appid}.metainfo.xml -t $out/share/metainfo
+    install -D assets/icons/hicolor/scalable/apps/${appid}.svg -t $out/share/icons/hicolor/scalable/apps
+
+    mkdir -p assets/locale
+    cat po/LINGUAS | while read lang; do
+      mkdir -p assets/locale/$lang/LC_MESSAGES;
+      msgfmt -o assets/locale/$lang/LC_MESSAGES/${appid}.mo po/$lang.po;
+    done
+    cp -r assets/locale -t $out/share
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Search through all your files";
+    homepage = "https://github.com/luleyleo/clapgrep";
+    license = with lib.licenses; [ gpl3Only ];
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ pluiedev ];
+    mainProgram = "clapgrep";
+  };
+}
