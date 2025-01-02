From: "totaltaxamount" <shieldscoen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] high-tide: init at 0.1.0
Date: Thu, 02 Jan 2025 01:06:12 +0000
Message-ID: <370085.patch.7418ef813357@nixpkgs.nixlore.dev>
In-Reply-To: <370085@nixpkgs.nixlore.dev>
References: <370085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370085/commits/7418ef8133570a2c622d7e657d3ca39dfd470ee4
X-GitHub-Login: TotalTaxAmount
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/high-tide/package.nix | 81 +++++++++++++++++++++++++++
 1 file changed, 81 insertions(+)
 create mode 100644 pkgs/by-name/hi/high-tide/package.nix

diff --git a/pkgs/by-name/hi/high-tide/package.nix b/pkgs/by-name/hi/high-tide/package.nix
new file mode 100644
index 000000000000..903da2722afd
--- /dev/null
+++ b/pkgs/by-name/hi/high-tide/package.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+  meson,
+  gettext,
+  blueprint-compiler,
+  python3,
+  gtk4,
+  cmake,
+  pkg-config,
+  desktop-file-utils,
+  ninja,
+  libadwaita,
+  wrapGAppsHook4,
+  gobject-introspection,
+  gst_all_1,
+  libsecret,
+  glib-networking,
+}:
+
+let
+  pythonEnv = python3.withPackages (
+    pypkgs: with pypkgs; [
+      pygobject3
+      gst-python
+      requests
+      tidalapi
+    ]
+  );
+in
+stdenv.mkDerivation rec {
+  pname = "high-tide";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "Nokse22";
+    repo = pname;
+    rev = "f5192ce";
+    hash = "sha256-Sm2BrxXIu7wutBm/Oy8aCv+yamcJG3kt5za3uYESbMI=";
+  };
+
+  buildInputs = [
+    gst_all_1.gst-plugins-base
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-bad
+    pythonEnv
+    gtk4
+    libsecret
+    glib-networking
+  ];
+
+  nativeBuildInputs = [
+    meson
+    cmake
+    desktop-file-utils
+    ninja
+    gettext
+    blueprint-compiler
+    wrapGAppsHook4
+    gobject-introspection
+    pkg-config
+    libadwaita
+  ];
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      # XDG_CACHE_HOME needs to be set, or high-tide will save images to its working dir.
+      --prefix XDG_CACHE_HOME : "/tmp"
+    )
+  '';
+
+  meta = with lib; {
+    description = "Linux client for TIDAL streaming service ";
+    homepage = "https://github.com/Nokse22/high-tide";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ totaltax ];
+    platforms = platforms.linux;
+  };
+}
