From: "ners" <ners@gmx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nvidia-settings: init at 565.77
Date: Thu, 23 Jan 2025 10:06:36 +0000
Message-ID: <376064.patch.b3eb897139b2@nixpkgs.nixlore.dev>
In-Reply-To: <376064@nixpkgs.nixlore.dev>
References: <376064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376064/commits/b3eb897139b2558ec7fcbe5f56bc49d93cee8b1e
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nv/nvidia-settings/package.nix | 74 +++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/nv/nvidia-settings/package.nix

diff --git a/pkgs/by-name/nv/nvidia-settings/package.nix b/pkgs/by-name/nv/nvidia-settings/package.nix
new file mode 100644
index 000000000000..fc4420088209
--- /dev/null
+++ b/pkgs/by-name/nv/nvidia-settings/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  gnum4,
+  gtk2,
+  gtk3,
+  jansson,
+  libvdpau,
+  vulkan-headers,
+  wayland-scanner,
+  xorg,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "nvidia-settings";
+  version = "565.77";
+
+  src = fetchFromGitHub {
+    owner = "NVIDIA";
+    repo = "nvidia-settings";
+    tag = version;
+    hash = "sha256-VUetj3LlOSz/LB+DDfMCN34uA4bNTTpjDrb6C6Iwukk=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    gnum4
+    gtk2
+    gtk3
+    jansson
+    libvdpau.dev
+    vulkan-headers
+    wayland-scanner
+    xorg.libXv.dev
+    xorg.libXxf86vm.dev
+  ];
+
+  enableParallelBuilding = true;
+
+  env.NV_USE_BUNDLED_LIBJANSSON = "0";
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  postInstall = ''
+    install -D -m644 doc/nvidia-settings.desktop "$out/share/applications/nvidia-settings.desktop"
+    install -D -m644 doc/nvidia-settings.png "$out/share/pixmaps/nvidia-settings.png"
+    sed \
+      -e "s:__UTILS_PATH__:$out/bin:" \
+      -e "s:__PIXMAP_PATH__:$out/share/pixmaps:" \
+      -e 's/__NVIDIA_SETTINGS_DESKTOP_CATEGORIES__/Settings;HardwareSettings;/' \
+      -e 's/Icon=.*/Icon=nvidia-settings/' \
+      -i "$out/share/applications/nvidia-settings.desktop"
+  '';
+
+  postFixup = ''
+    patchelf $out/bin/nvidia-settings --add-rpath $out/lib
+  '';
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    description = "Tool for configuring the NVIDIA graphics driver";
+    homepage = "https://github.com/NVIDIA/nvidia-settings";
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ ners ];
+  };
+}
