From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whatsapp-for-linux: rename to wasistlos
Date: Thu, 30 Jan 2025 14:30:34 +0000
Message-ID: <377990.patch.69b0d1d51014@nixpkgs.nixlore.dev>
In-Reply-To: <377990@nixpkgs.nixlore.dev>
References: <377990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377990/commits/69b0d1d5101498d13df2dd6630678526fbb6e0a3
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wasistlos/package.nix         | 83 +++++++++++++++++++
 .../by-name/wh/whatsapp-for-linux/package.nix | 83 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 3 files changed, 84 insertions(+), 83 deletions(-)
 create mode 100644 pkgs/by-name/wa/wasistlos/package.nix
 delete mode 100644 pkgs/by-name/wh/whatsapp-for-linux/package.nix

diff --git a/pkgs/by-name/wa/wasistlos/package.nix b/pkgs/by-name/wa/wasistlos/package.nix
new file mode 100644
index 000000000000..ff96d89d7d92
--- /dev/null
+++ b/pkgs/by-name/wa/wasistlos/package.nix
@@ -0,0 +1,83 @@
+{
+  fetchFromGitHub,
+  lib,
+  stdenv,
+  cmake,
+  glib-networking,
+  gst_all_1,
+  gtkmm3,
+  libayatana-appindicator,
+  libcanberra,
+  libepoxy,
+  libpsl,
+  libdatrie,
+  libdeflate,
+  libselinux,
+  libsepol,
+  libsysprof-capture,
+  libthai,
+  libxkbcommon,
+  sqlite,
+  pcre,
+  pcre2,
+  pkg-config,
+  webkitgtk_4_0,
+  wrapGAppsHook3,
+  xorg,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "wasistlos";
+  version = "1.7.0";
+
+  src = fetchFromGitHub {
+    owner = "xeco23";
+    repo = "WasIstLos";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-h07Qf34unwtyc1VDtCCkukgBDJIvYNgESwAylbsjVsQ=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    glib-networking
+    gst_all_1.gst-libav
+    gst_all_1.gst-plugins-bad
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gtkmm3
+    libayatana-appindicator
+    libcanberra
+    libdatrie
+    libdeflate
+    libepoxy
+    libpsl
+    libselinux
+    libsepol
+    libsysprof-capture
+    libthai
+    libxkbcommon
+    pcre
+    pcre2
+    sqlite
+    webkitgtk_4_0
+    xorg.libXdmcp
+    xorg.libXtst
+  ];
+
+  meta = {
+    homepage = "https://github.com/xeco23/WasIstLos";
+    description = "Unofficial WhatsApp desktop application";
+    mainProgram = "wasistlos";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ bartuka ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+  };
+})
diff --git a/pkgs/by-name/wh/whatsapp-for-linux/package.nix b/pkgs/by-name/wh/whatsapp-for-linux/package.nix
deleted file mode 100644
index b7bd51e94a11..000000000000
--- a/pkgs/by-name/wh/whatsapp-for-linux/package.nix
+++ /dev/null
@@ -1,83 +0,0 @@
-{
-  fetchFromGitHub,
-  lib,
-  stdenv,
-  cmake,
-  glib-networking,
-  gst_all_1,
-  gtkmm3,
-  libayatana-appindicator,
-  libcanberra,
-  libepoxy,
-  libpsl,
-  libdatrie,
-  libdeflate,
-  libselinux,
-  libsepol,
-  libsysprof-capture,
-  libthai,
-  libxkbcommon,
-  sqlite,
-  pcre,
-  pcre2,
-  pkg-config,
-  webkitgtk_4_0,
-  wrapGAppsHook3,
-  xorg,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "whatsapp-for-linux";
-  version = "1.7.0";
-
-  src = fetchFromGitHub {
-    owner = "eneshecan";
-    repo = "whatsapp-for-linux";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-h07Qf34unwtyc1VDtCCkukgBDJIvYNgESwAylbsjVsQ=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    glib-networking
-    gst_all_1.gst-libav
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gtkmm3
-    libayatana-appindicator
-    libcanberra
-    libdatrie
-    libdeflate
-    libepoxy
-    libpsl
-    libselinux
-    libsepol
-    libsysprof-capture
-    libthai
-    libxkbcommon
-    pcre
-    pcre2
-    sqlite
-    webkitgtk_4_0
-    xorg.libXdmcp
-    xorg.libXtst
-  ];
-
-  meta = {
-    homepage = "https://github.com/eneshecan/whatsapp-for-linux";
-    description = "Whatsapp desktop messaging app";
-    mainProgram = "whatsapp-for-linux";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ bartuka ];
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-    ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 54a3db7d0a87..41870783694f 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1497,6 +1497,7 @@ mapAliases {
   webkitgtk = lib.warnOnInstantiate "Explicitly set the ABI version of 'webkitgtk'" webkitgtk_4_0;
   webmetro = throw "'webmetro' has been removed due to lack of upstream maintenance"; # Added 2025-01-25
   wg-bond = throw "'wg-bond' has been removed due to lack of upstream maintenance"; # Added 2025-01-25
+  whatsapp-for-linux = wasistlos; # Added 2025-01-30
   wineWayland = wine-wayland;
   win-virtio = virtio-win; # Added 2023-10-17
   wireguard-vanity-address = throw "'wireguard-vanity-address' has been removed due to lack of upstream maintenance"; # Added 2025-01-26
