From: "iamanaws" <78835633+Iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] textcompare: init at 0.1.2
Date: Sat, 05 Apr 2025 03:13:40 +0000
Message-ID: <396190.patch.071b19310e86@nixpkgs.nixlore.dev>
In-Reply-To: <396190@nixpkgs.nixlore.dev>
References: <396190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396190/commits/071b19310e8689ae0d50770fdfe3f1d81bcc23ee
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/textcompare/package.nix | 60 +++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/te/textcompare/package.nix

diff --git a/pkgs/by-name/te/textcompare/package.nix b/pkgs/by-name/te/textcompare/package.nix
new file mode 100644
index 000000000000..281aa11c48e8
--- /dev/null
+++ b/pkgs/by-name/te/textcompare/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  desktop-file-utils,
+  gjs,
+  gobject-introspection,
+  gtksourceview5,
+  gtk4,
+  libadwaita,
+  meson,
+  ninja,
+  wrapGAppsHook4,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "textcompare";
+  version = "0.1.2";
+
+  src = fetchFromGitHub {
+    owner = "josephmawa";
+    repo = "TextCompare";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-npF2kCYeW/RGaS7x2FrHEX3BdmO8CXj47biOw9IZ4nk=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    desktop-file-utils
+    gjs
+    gobject-introspection
+    gtk4
+    meson
+    ninja
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    gjs
+    gtksourceview5
+    libadwaita
+  ];
+
+  preFixup = ''
+    sed -i "1 a imports.package._findEffectiveEntryPointName = () => 'io.github.josephmawa.TextCompare';" $out/bin/io.github.josephmawa.TextCompare
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Simple desktop app to compare old and new text";
+    homepage = "https://github.com/josephmawa/TextCompare";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ iamanaws ];
+    mainProgram = "io.github.josephmawa.TextCompare";
+    platforms = lib.lists.intersectLists lib.platforms.linux gjs.meta.platforms;
+  };
+})
