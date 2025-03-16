From: "Zitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nwg-icon-picker: init at 0.1.1
Date: Sun, 16 Mar 2025 13:33:57 +0000
Message-ID: <390384.patch.3d0f1e736ac2@nixpkgs.nixlore.dev>
In-Reply-To: <390384@nixpkgs.nixlore.dev>
References: <390384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390384/commits/3d0f1e736ac2c3a6c6bac0825c2c39b53d2ac0b2
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nw/nwg-icon-picker/package.nix | 54 +++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/nw/nwg-icon-picker/package.nix

diff --git a/pkgs/by-name/nw/nwg-icon-picker/package.nix b/pkgs/by-name/nw/nwg-icon-picker/package.nix
new file mode 100644
index 000000000000..9d5235a6b073
--- /dev/null
+++ b/pkgs/by-name/nw/nwg-icon-picker/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  wrapGAppsHook3,
+  gobject-introspection,
+  gtk3,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "nwg-icon-picker";
+  version = "0.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "nwg-piotr";
+    repo = "nwg-icon-picker";
+    tag = "v${version}";
+    hash = "sha256-Gm3JhS6eq2mSex4VFe71tRf13qWDCSqXoiMvNIhu9Sw=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+    wrapGAppsHook3
+    gobject-introspection
+  ];
+
+  dependencies = with python3Packages; [
+    pygobject3
+    gtk3
+  ];
+
+  postInstall = ''
+    install -Dm444 -t $out/share/pixmaps/ nwg-icon-picker.svg
+    install -Dm444 -t $out/share/applications/ nwg-icon-picker.desktop
+  '';
+
+  # prevent double wrapped binary
+  dontWrapGApps = true;
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  pythonImportsCheck = [
+    "gi"
+  ];
+
+  meta = {
+    description = "GTK icon chooser with a text search option";
+    homepage = "https://github.com/nwg-piotr/nwg-icon-picker";
+    license = lib.licenses.mit;
+    mainProgram = "nwg-icon-picker";
+    maintainers = with lib.maintainers; [ quantenzitrone ];
+  };
+}
