From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] pidgin3: init at 2.92.1
Date: Tue, 22 Oct 2024 06:04:52 +0000
Message-ID: <350411.patch.55aeb6ea547b@nixpkgs.nixlore.dev>
In-Reply-To: <350411@nixpkgs.nixlore.dev>
References: <350411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350411/commits/55aeb6ea547b6ca222f3f88a92de3dd6ef33e114
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pidgin3/package.nix | 112 ++++++++++++++++++++++++++++
 1 file changed, 112 insertions(+)
 create mode 100644 pkgs/by-name/pi/pidgin3/package.nix

diff --git a/pkgs/by-name/pi/pidgin3/package.nix b/pkgs/by-name/pi/pidgin3/package.nix
new file mode 100644
index 000000000000..db8148621de2
--- /dev/null
+++ b/pkgs/by-name/pi/pidgin3/package.nix
@@ -0,0 +1,112 @@
+{
+  lib,
+  stdenv,
+  fetchhg,
+  meson,
+  ninja,
+  pkg-config,
+  gobject-introspection,
+  python3,
+  wrapGAppsHook4,
+  cmake,
+  libadwaita,
+  libxml2,
+  json-glib,
+  libsoup_3,
+  libsecret,
+  sqlite,
+  birb,
+  seagull,
+  xeme,
+  gplugin,
+  hasl,
+  ibis,
+  glib-networking,
+  gi-docgen,
+  libspelling,
+  gst_all_1,
+  enableKwalletSupport ? stdenv.hostPlatform.isLinux,
+  kdePackages,
+  # https://keep.imfreedom.org/pidgin/pidgin/file/tip/meson_options.txt
+  # See 'Protocol Plugins' for a list of plugins
+  enableSipPlugin ? false,
+  sofia_sip,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pidgin3";
+  version = "2.92.1";
+
+  src = fetchhg {
+    url = "https://keep.imfreedom.org/pidgin/pidgin";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-xP4aEPnJVxnNMbjjjsXZuuVYQPCDAgcvGgKn5nn8M60=";
+  };
+
+  postPatch = ''
+    patchShebangs --build mkmesonconf.py
+    patchShebangs --build scripts/check_license_header.py
+  '';
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    gobject-introspection
+    python3
+    wrapGAppsHook4
+  ]
+  ++ lib.optionals enableKwalletSupport [
+    cmake
+  ];
+
+  buildInputs = [
+    libadwaita
+    libxml2
+    json-glib
+    libsoup_3
+    libsecret
+    sqlite
+    birb
+    seagull
+    xeme
+    gplugin
+    hasl
+    ibis
+    glib-networking
+    gi-docgen
+    libspelling
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-bad
+    gst_all_1.gst-plugins-ugly
+  ]
+  ++ lib.optionals enableKwalletSupport [
+    kdePackages.kwallet
+  ]
+  ++ lib.optionals enableSipPlugin [
+    sofia_sip
+  ];
+
+  mesonFlags = [
+    # Haven't figured out how to make kwallet discoverable to meson
+    (lib.mesonEnable "kwallet" enableKwalletSupport)
+    (lib.mesonEnable "libsecret" true)
+    (lib.mesonBool "doc" true)
+    (lib.mesonEnable "sip" enableSipPlugin)
+  ];
+
+  dontWrapQtApps = true;
+
+  doCheck = true;
+
+  meta = {
+    description = "Multi-protocol instant messaging client, 3rd version in development";
+    homepage = "https://pidgin.im";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "pidgin3";
+    maintainers = with lib.maintainers; [ aleksana ];
+    platforms = lib.platforms.unix;
+  };
+})
