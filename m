From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pugl: init at 0-unstable-2024-10-06
Date: Sun, 17 Nov 2024 06:48:16 +0000
Message-ID: <356644.patch.6e68add23712@nixpkgs.nixlore.dev>
In-Reply-To: <356644@nixpkgs.nixlore.dev>
References: <356644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356644/commits/6e68add23712c0004b421d82c9a1e4e5f9e7d8d3
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pugl/package.nix | 65 ++++++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/pu/pugl/package.nix

diff --git a/pkgs/by-name/pu/pugl/package.nix b/pkgs/by-name/pu/pugl/package.nix
new file mode 100644
index 000000000000..2af38bb31d1b
--- /dev/null
+++ b/pkgs/by-name/pu/pugl/package.nix
@@ -0,0 +1,65 @@
+{
+  stdenv,
+  lib,
+  meson,
+  fetchFromGitHub,
+  pkg-config,
+  xorg,
+  libGL,
+  cairo,
+  glslang,
+  python3,
+  doxygen,
+  vulkan-loader,
+  vulkan-headers,
+  sphinx,
+  sphinxygen,
+  ninja,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pugl";
+  version = "0-unstable-2024-10-06";
+
+  src = fetchFromGitHub {
+    owner = "lv2";
+    repo = "pugl";
+    rev = "edd13c1b952b16633861855fcdbdd164e87b3c0a";
+    hash = "sha256-s7uvA3F16VxJgaKlQWQP9rQtzzlD1NuebIgR5L3yHw4=";
+  };
+
+  postPatch = ''
+    patchShebangs .
+  '';
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    python3
+    pkg-config
+    doxygen
+    glslang
+    sphinxygen
+    sphinx
+    python3.pkgs.sphinx-lv2-theme
+  ];
+
+  buildInputs = [
+    xorg.libX11
+    xorg.libXcursor
+    xorg.libXrandr
+    libGL
+    vulkan-loader
+    vulkan-headers
+    xorg.libXext
+    cairo
+  ];
+
+  meta = {
+    homepage = "https://github.com/lv2/pugl";
+    maintainers = with lib.maintainers; [ bot-wxt1221 ];
+    platforms = lib.platforms.unix;
+    license = lib.licenses.isc;
+    description = "Minimal portable API for embeddable GUIs";
+  };
+})
