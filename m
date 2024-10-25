From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] valent: move to by-name
Date: Fri, 25 Oct 2024 01:15:03 +0000
Message-ID: <351059.patch.22e2235561e4@nixpkgs.nixlore.dev>
In-Reply-To: <351059@nixpkgs.nixlore.dev>
References: <351059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351059/commits/22e2235561e4e98c7aececa929f36c9e42c2c814
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/valent/default.nix | 91 -----------------------
 pkgs/by-name/va/valent/package.nix        | 91 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 -
 3 files changed, 91 insertions(+), 93 deletions(-)
 delete mode 100644 pkgs/applications/misc/valent/default.nix
 create mode 100644 pkgs/by-name/va/valent/package.nix

diff --git a/pkgs/applications/misc/valent/default.nix b/pkgs/applications/misc/valent/default.nix
deleted file mode 100644
index a566cff08bdd..000000000000
--- a/pkgs/applications/misc/valent/default.nix
+++ /dev/null
@@ -1,91 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, desktop-file-utils
-, meson
-, ninja
-, pkg-config
-, wrapGAppsHook4
-, evolution-data-server-gtk4
-, glib
-, glib-networking
-, gnutls
-, gst_all_1
-, json-glib
-, libadwaita
-, libpeas2
-, libportal-gtk4
-, pipewire
-, pulseaudio
-, sqlite
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "valent";
-  version = "1.0.0.alpha.45";
-
-  src = fetchFromGitHub {
-    owner = "andyholmes";
-    repo = "valent";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-hOVWvk4U6VoWAvXNHK1vTm/am69EFqDmSb0NofWVQj8=";
-    fetchSubmodules = true;
-  };
-
-  nativeBuildInputs = [
-    desktop-file-utils
-    meson
-    ninja
-    pkg-config
-    wrapGAppsHook4
-  ];
-
-  buildInputs = [
-    evolution-data-server-gtk4
-    glib
-    glib-networking
-    gnutls
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    json-glib
-    libadwaita
-    libpeas2
-    libportal-gtk4
-    pipewire
-    pulseaudio
-    sqlite
-  ];
-
-  mesonFlags = [
-    "-Dplugin_bluez=true"
-    # FIXME: libpeas2 (and libpeas) not compiled with -Dvapi=true
-#    "-Dvapi=false"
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
index 000000000000..a566cff08bdd
--- /dev/null
+++ b/pkgs/by-name/va/valent/package.nix
@@ -0,0 +1,91 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, desktop-file-utils
+, meson
+, ninja
+, pkg-config
+, wrapGAppsHook4
+, evolution-data-server-gtk4
+, glib
+, glib-networking
+, gnutls
+, gst_all_1
+, json-glib
+, libadwaita
+, libpeas2
+, libportal-gtk4
+, pipewire
+, pulseaudio
+, sqlite
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "valent";
+  version = "1.0.0.alpha.45";
+
+  src = fetchFromGitHub {
+    owner = "andyholmes";
+    repo = "valent";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-hOVWvk4U6VoWAvXNHK1vTm/am69EFqDmSb0NofWVQj8=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    desktop-file-utils
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    evolution-data-server-gtk4
+    glib
+    glib-networking
+    gnutls
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    json-glib
+    libadwaita
+    libpeas2
+    libportal-gtk4
+    pipewire
+    pulseaudio
+    sqlite
+  ];
+
+  mesonFlags = [
+    "-Dplugin_bluez=true"
+    # FIXME: libpeas2 (and libpeas) not compiled with -Dvapi=true
+#    "-Dvapi=false"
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
index a83767058ee7..0fc313875a93 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37925,8 +37925,6 @@ with pkgs;
 
   unixcw = libsForQt5.callPackage ../applications/radio/unixcw { };
 
-  valent = callPackage ../applications/misc/valent { };
-
   vault-medusa = callPackage ../tools/security/vault-medusa { };
 
   vault-ssh-plus = callPackage ../tools/security/vault-ssh-plus { };
