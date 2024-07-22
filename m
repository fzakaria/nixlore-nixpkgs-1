From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gearlever: init at 2.0.1
Date: Mon, 22 Jul 2024 14:00:04 +0000
Message-ID: <329165.patch.4dae72b2f529@nixpkgs.nixlore.dev>
In-Reply-To: <329165@nixpkgs.nixlore.dev>
References: <329165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329165/commits/4dae72b2f5291f04b1ff8df6ff0605988bc09e65
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gearlever/package.nix | 117 ++++++++++++++++++++++++++
 1 file changed, 117 insertions(+)
 create mode 100644 pkgs/by-name/ge/gearlever/package.nix

diff --git a/pkgs/by-name/ge/gearlever/package.nix b/pkgs/by-name/ge/gearlever/package.nix
new file mode 100644
index 000000000000..ff238a7b6a7f
--- /dev/null
+++ b/pkgs/by-name/ge/gearlever/package.nix
@@ -0,0 +1,117 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  stdenv,
+  meson,
+  ninja,
+  pkg-config,
+  gobject-introspection,
+  wrapGAppsHook4,
+  desktop-file-utils,
+  libadwaita,
+  file,
+  p7zip,
+  which,
+  appimage-run,
+  gtk4,
+  bintools,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "gearlever";
+  version = "2.0.1";
+  pyproject = false; # Built with meson
+
+  src = fetchFromGitHub {
+    owner = "mijorus";
+    repo = "gearlever";
+    rev = version;
+    hash = "sha256-f4rQXenJCZiDC9MRQkjy0mOiNkWzOPSS05GXHXlhUao=";
+  };
+
+  postPatch =
+    # https://github.com/NixOS/nixpkgs/issues/302605
+    # But since the author only builds on flatpak, we don't expect much on it...
+    ''
+      substituteInPlace build-aux/meson/postinstall.py \
+        --replace-fail 'gtk-update-icon-cache' 'gtk4-update-icon-cache'
+    ''
+    # Some attempts to overcome flatpak assumptions
+    + ''
+      substituteInPlace src/lib/utils.py \
+        --replace-fail '/run/host/os-release' '/etc/os-release'
+
+      substituteInPlace src/lib/terminal.py \
+        --replace-fail "cmd = ['flatpak-spawn', '--host', *command]" "cmd = [*command]"
+    ''
+    # Use gtk4 instead of gtk3 to get smaller closure size
+    + ''
+      substituteInPlace src/providers/AppImageProvider.py \
+        --replace-fail "gtk-launch" "gtk4-launch"
+    ''
+    # We don't have `arch` in coreutils, so just return a string in advance
+    + ''
+      substituteInPlace src/AppDetails.py \
+        --replace-fail "sandbox_sh(['arch'])" '"${stdenv.hostPlatform.uname.processor}"'
+    '';
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    gobject-introspection
+    wrapGAppsHook4
+    desktop-file-utils
+  ];
+
+  buildInputs = [ libadwaita ];
+
+  dependencies = with python3Packages; [
+    pygobject3
+    dbus-python
+    pyxdg
+    requests
+  ];
+
+  dontWrapGApps = true;
+
+  makeWrapperArgs = [
+    "\${gappsWrapperArgs[@]}"
+    "--prefix PATH : ${
+      lib.makeBinPath [
+        file
+        p7zip
+        which
+        appimage-run
+        desktop-file-utils # update-desktop-database
+        gtk4.dev # gtk4-launch
+        bintools # readelf
+      ]
+    }"
+  ];
+
+  meta = {
+    description = "Manage AppImages with ease";
+    longDescription = ''
+      Features:
+
+      - Integrate AppImages into your app menu with just one click
+      - Drag and drop files directly from your file manager
+      - Keep all the AppImages organized in a custom folder
+      - Open new AppImages directly with Gear lever
+      - Manage updates: keep older versions installed or replace
+        them with the latest release
+      - Save CLI apps with their executable name automatically
+      - Modern and Fresh UI
+    '';
+    homepage = "https://mijorus.it/projects/gearlever";
+    license = with lib.licenses; [
+      gpl3Plus
+      cc0
+    ];
+    mainProgram = "gearlever";
+    maintainers = with lib.maintainers; [ aleksana ];
+    platforms = lib.platforms.linux;
+  };
+}
