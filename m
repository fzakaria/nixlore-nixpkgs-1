From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] valent: move to pkgs/by-name
Date: Fri, 01 Nov 2024 15:16:15 +0000
Message-ID: <352892.patch.7e2ce73bbd7e@nixpkgs.nixlore.dev>
In-Reply-To: <352892@nixpkgs.nixlore.dev>
References: <352892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352892/commits/7e2ce73bbd7e0e0678b4a9402d215bf1b26f6745
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/valent/default.nix | 95 -----------------------
 pkgs/by-name/va/valent/package.nix        | 95 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 -
 3 files changed, 95 insertions(+), 97 deletions(-)
 delete mode 100644 pkgs/applications/misc/valent/default.nix
 create mode 100644 pkgs/by-name/va/valent/package.nix

diff --git a/pkgs/applications/misc/valent/default.nix b/pkgs/applications/misc/valent/default.nix
deleted file mode 100644
index 2b3ad209759a..000000000000
--- a/pkgs/applications/misc/valent/default.nix
+++ /dev/null
@@ -1,95 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, desktop-file-utils
-, meson
-, ninja
-, pkg-config
-, wrapGAppsHook4
-, vala
-, evolution-data-server-gtk4
-, gdk-pixbuf
-, glib
-, glib-networking
-, gnutls
-, gst_all_1
-, json-glib
-, libadwaita
-, libpeas2
-, libphonenumber
-, libportal-gtk4
-, pipewire
-, pulseaudio
-, tinysparql
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "valent";
-  version = "1.0.0.alpha.46";
-
-  src = fetchFromGitHub {
-    owner = "andyholmes";
-    repo = "valent";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-DpDHU1l8Pot0RwVR1rL9fIhMHo18eo7nTecnSa3hG2E=";
-    fetchSubmodules = true;
-  };
-
-  nativeBuildInputs = [
-    desktop-file-utils
-    meson
-    ninja
-    pkg-config
-    wrapGAppsHook4
-    vala
-  ];
-
-  buildInputs = [
-    evolution-data-server-gtk4
-    gdk-pixbuf
-    glib
-    glib-networking
-    gnutls
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    json-glib
-    libadwaita
-    libpeas2
-    libphonenumber
-    libportal-gtk4
-    pipewire
-    pulseaudio
-    tinysparql
-  ];
-
-  mesonFlags = [
-    "-Dplugin_bluez=true"
-  ];
-
-  meta = {
-    description = "Implementation of the KDE Connect protocol, built on GNOME platform libraries";
-    mainProgram = "valent";
-    longDescription = ''
-      Note that you have to open firewall ports for other devices
-      to connect to it. Use either:
-      ```nix
-      programs.kdeconnect = {
-        enable = true;
-        package = pkgs.valent;
-      }
-      ```
-      or open corresponding firewall ports directly:
-      ```nix
-      networking.firewall = rec {
-        allowedTCPPortRanges = [ { from = 1714; to = 1764; } ];
-        allowedUDPPortRanges = allowedTCPPortRanges;
-      }
-      ```
-    '';
-    homepage = "https://valent.andyholmes.ca";
-    changelog = "https://github.com/andyholmes/valent/blob/${finalAttrs.src.rev}/CHANGELOG.md";
-    license = with lib.licenses; [ gpl3Plus cc0 cc-by-sa-30 ];
-    maintainers = with lib.maintainers; [ aleksana ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/va/valent/package.nix b/pkgs/by-name/va/valent/package.nix
new file mode 100644
index 000000000000..2b3ad209759a
--- /dev/null
+++ b/pkgs/by-name/va/valent/package.nix
@@ -0,0 +1,95 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, desktop-file-utils
+, meson
+, ninja
+, pkg-config
+, wrapGAppsHook4
+, vala
+, evolution-data-server-gtk4
+, gdk-pixbuf
+, glib
+, glib-networking
+, gnutls
+, gst_all_1
+, json-glib
+, libadwaita
+, libpeas2
+, libphonenumber
+, libportal-gtk4
+, pipewire
+, pulseaudio
+, tinysparql
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "valent";
+  version = "1.0.0.alpha.46";
+
+  src = fetchFromGitHub {
+    owner = "andyholmes";
+    repo = "valent";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-DpDHU1l8Pot0RwVR1rL9fIhMHo18eo7nTecnSa3hG2E=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    desktop-file-utils
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook4
+    vala
+  ];
+
+  buildInputs = [
+    evolution-data-server-gtk4
+    gdk-pixbuf
+    glib
+    glib-networking
+    gnutls
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    json-glib
+    libadwaita
+    libpeas2
+    libphonenumber
+    libportal-gtk4
+    pipewire
+    pulseaudio
+    tinysparql
+  ];
+
+  mesonFlags = [
+    "-Dplugin_bluez=true"
+  ];
+
+  meta = {
+    description = "Implementation of the KDE Connect protocol, built on GNOME platform libraries";
+    mainProgram = "valent";
+    longDescription = ''
+      Note that you have to open firewall ports for other devices
+      to connect to it. Use either:
+      ```nix
+      programs.kdeconnect = {
+        enable = true;
+        package = pkgs.valent;
+      }
+      ```
+      or open corresponding firewall ports directly:
+      ```nix
+      networking.firewall = rec {
+        allowedTCPPortRanges = [ { from = 1714; to = 1764; } ];
+        allowedUDPPortRanges = allowedTCPPortRanges;
+      }
+      ```
+    '';
+    homepage = "https://valent.andyholmes.ca";
+    changelog = "https://github.com/andyholmes/valent/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = with lib.licenses; [ gpl3Plus cc0 cc-by-sa-30 ];
+    maintainers = with lib.maintainers; [ aleksana ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 364bf2acce85..0a6bc6873f6f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37828,8 +37828,6 @@ with pkgs;
 
   unixcw = libsForQt5.callPackage ../applications/radio/unixcw { };
 
-  valent = callPackage ../applications/misc/valent { };
-
   vault-medusa = callPackage ../tools/security/vault-medusa { };
 
   vault-ssh-plus = callPackage ../tools/security/vault-ssh-plus { };
