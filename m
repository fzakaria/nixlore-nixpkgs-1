From: "js6pak" <me@6pak.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gpu-screen-recorder-ui: init at 1.12.2
Date: Tue, 31 Dec 2024 05:09:55 +0000
Message-ID: <369574.patch.253813e0bbb8@nixpkgs.nixlore.dev>
In-Reply-To: <369574@nixpkgs.nixlore.dev>
References: <369574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369574/commits/253813e0bbb8b31ffe305cc5e36f89a98ba29679
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gp/gpu-screen-recorder-ui/package.nix     | 114 ++++++++++++++++++
 .../remove-gnome-postinstall.patch            |  14 +++
 2 files changed, 128 insertions(+)
 create mode 100644 pkgs/by-name/gp/gpu-screen-recorder-ui/package.nix
 create mode 100644 pkgs/by-name/gp/gpu-screen-recorder-ui/remove-gnome-postinstall.patch

diff --git a/pkgs/by-name/gp/gpu-screen-recorder-ui/package.nix b/pkgs/by-name/gp/gpu-screen-recorder-ui/package.nix
new file mode 100644
index 000000000000..98672f539c63
--- /dev/null
+++ b/pkgs/by-name/gp/gpu-screen-recorder-ui/package.nix
@@ -0,0 +1,114 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+  pkg-config,
+  meson,
+  ninja,
+  makeWrapper,
+  gpu-screen-recorder,
+  gpu-screen-recorder-notification,
+  libx11,
+  libxrender,
+  libxrandr,
+  libxcomposite,
+  libxi,
+  libxcursor,
+  libxkbcommon,
+  libglvnd,
+  libpulseaudio,
+  libdrm,
+  dbus,
+  wayland,
+  wayland-scanner,
+  pango,
+  wrapperDir ? "/run/wrappers/bin",
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gpu-screen-recorder-ui";
+  version = "1.12.2";
+
+  src = fetchgit {
+    url = "https://repo.dec05eba.com/gpu-screen-recorder-ui";
+    tag = finalAttrs.version;
+    hash = "sha256-9hm5Guv+C1++hVmJ43xw9SkyqDv8hJk3SNEImbulLOs=";
+  };
+
+  patches = [
+    ./remove-gnome-postinstall.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace depends/mglpp/depends/mgl/src/gl.c \
+      --replace-fail "libGL.so.1" "${lib.getLib libglvnd}/lib/libGL.so.1" \
+      --replace-fail "libGLX.so.0" "${lib.getLib libglvnd}/lib/libGLX.so.0" \
+      --replace-fail "libEGL.so.1" "${lib.getLib libglvnd}/lib/libEGL.so.1"
+
+    substituteInPlace gpu-screen-recorder.desktop \
+      --replace-fail "Exec=gsr-ui" "Exec=$out/bin/gsr-ui"
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+    meson
+    ninja
+    makeWrapper
+  ];
+
+  buildInputs = [
+    libx11
+    libxrender
+    libxrandr
+    libxcomposite
+    libxi
+    libxcursor
+    libxkbcommon
+    libglvnd
+    libpulseaudio
+    libdrm
+    dbus
+    wayland
+    wayland-scanner
+    pango
+  ];
+
+  mesonBuildType = "release";
+
+  mesonFlags = [
+    # Handled by the module
+    (lib.mesonBool "capabilities" false)
+  ];
+
+  postInstall =
+    let
+      gpu-screen-recorder-wrapped = gpu-screen-recorder.override {
+        inherit wrapperDir;
+      };
+    in
+    ''
+      wrapProgram "$out/bin/gsr-ui" \
+        --prefix PATH : "${wrapperDir}" \
+        --suffix PATH : "${
+          lib.makeBinPath [
+            gpu-screen-recorder-wrapped
+            gpu-screen-recorder-notification
+          ]
+        }"
+    '';
+
+  passthru.updateScript = gitUpdater { };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Fullscreen overlay UI for GPU Screen Recorder in the style of ShadowPlay";
+    homepage = "https://git.dec05eba.com/gpu-screen-recorder-ui/about/";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "gsr-ui";
+    maintainers = with lib.maintainers; [ js6pak ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/gp/gpu-screen-recorder-ui/remove-gnome-postinstall.patch b/pkgs/by-name/gp/gpu-screen-recorder-ui/remove-gnome-postinstall.patch
new file mode 100644
index 000000000000..f064a87de5d8
--- /dev/null
+++ b/pkgs/by-name/gp/gpu-screen-recorder-ui/remove-gnome-postinstall.patch
@@ -0,0 +1,14 @@
+diff --git a/meson.build b/meson.build
+index cf16e81..7c3629d 100644
+--- a/meson.build
++++ b/meson.build
+@@ -147,9 +147,6 @@ install_subdir('translations', install_dir : gsr_ui_resources_path)
+ if get_option('desktop-files') == true
+     install_data(files('gpu-screen-recorder.desktop'), install_dir : join_paths(prefix, datadir, 'applications'))
+     install_subdir('icons/hicolor', install_dir : icons_path)
+-
+-    gnome = import('gnome')
+-    gnome.post_install(update_desktop_database : true)
+ endif
+ 
+ if get_option('systemd') == true
