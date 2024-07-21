From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] upower-notify: move to by-name, rename
Date: Sun, 21 Jul 2024 08:40:47 +0000
Message-ID: <328863.patch.be896c0d9b61@nixpkgs.nixlore.dev>
In-Reply-To: <328863@nixpkgs.nixlore.dev>
References: <328863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328863/commits/be896c0d9b61dbf8190d9d2c99cf608f14806460
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
---
 pkgs/by-name/up/upower-notify/package.nix | 33 +++++++++++++++++++++++
 pkgs/tools/misc/upower-notify/default.nix | 33 -----------------------
 pkgs/top-level/aliases.nix                |  1 +
 pkgs/top-level/all-packages.nix           |  3 ---
 4 files changed, 34 insertions(+), 36 deletions(-)
 create mode 100644 pkgs/by-name/up/upower-notify/package.nix
 delete mode 100644 pkgs/tools/misc/upower-notify/default.nix

diff --git a/pkgs/by-name/up/upower-notify/package.nix b/pkgs/by-name/up/upower-notify/package.nix
new file mode 100644
index 000000000000..83ef9e95fb67
--- /dev/null
+++ b/pkgs/by-name/up/upower-notify/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+# To use upower-notify, the maintainer suggests adding something like this to your configuration.nix:
+#
+# service.xserver.displayManager.sessionCommands = ''
+#   ${pkgs.dunst}/bin/dunst -shrink -geometry 0x0-50-50 -key space & # ...if don't already have a dbus notification display app
+#   (sleep 3; exec ${pkgs.yeshup}/bin/yeshup ${pkgs.go-upower-notify}/bin/upower-notify) &
+# '';
+buildGoModule {
+  pname = "upower-notify";
+  version = "0-unstable-2024-07-20";
+
+  src = fetchFromGitHub {
+    owner = "omeid";
+    repo = "upower-notify";
+    rev = "c05ffbba9b8d475573be0908d75ac7c64d74be2d";
+    sha256 = "sha256-y+Cy3jkIfWiqF2HFopafdNSyGVA2ws4250Lg02rVxmo=";
+  };
+
+  vendorHash = "sha256-58zK6t3rb+19ilaQaNgsMVFQBYKPIV40ww8klrGbpnw=";
+  proxyVendor = true;
+
+  meta = with lib; {
+    description = "simple tool to give you Desktop Notifications about your battery";
+    mainProgram = "upower-notify";
+    homepage = "https://github.com/omeid/upower-notify";
+    maintainers = with maintainers; [ kamilchm ];
+  };
+}
diff --git a/pkgs/tools/misc/upower-notify/default.nix b/pkgs/tools/misc/upower-notify/default.nix
deleted file mode 100644
index 83ef9e95fb67..000000000000
--- a/pkgs/tools/misc/upower-notify/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-# To use upower-notify, the maintainer suggests adding something like this to your configuration.nix:
-#
-# service.xserver.displayManager.sessionCommands = ''
-#   ${pkgs.dunst}/bin/dunst -shrink -geometry 0x0-50-50 -key space & # ...if don't already have a dbus notification display app
-#   (sleep 3; exec ${pkgs.yeshup}/bin/yeshup ${pkgs.go-upower-notify}/bin/upower-notify) &
-# '';
-buildGoModule {
-  pname = "upower-notify";
-  version = "0-unstable-2024-07-20";
-
-  src = fetchFromGitHub {
-    owner = "omeid";
-    repo = "upower-notify";
-    rev = "c05ffbba9b8d475573be0908d75ac7c64d74be2d";
-    sha256 = "sha256-y+Cy3jkIfWiqF2HFopafdNSyGVA2ws4250Lg02rVxmo=";
-  };
-
-  vendorHash = "sha256-58zK6t3rb+19ilaQaNgsMVFQBYKPIV40ww8klrGbpnw=";
-  proxyVendor = true;
-
-  meta = with lib; {
-    description = "simple tool to give you Desktop Notifications about your battery";
-    mainProgram = "upower-notify";
-    homepage = "https://github.com/omeid/upower-notify";
-    maintainers = with maintainers; [ kamilchm ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1a5903a4d959..7bf9019c2c94 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -551,6 +551,7 @@ mapAliases ({
   google-chrome-dev = throw "'google-chrome-dev' has been removed due to the lack of maintenance in nixpkgs. Consider using 'google-chrome' instead."; # Added 2023-10-18
   google-gflags = throw "'google-gflags' has been renamed to/replaced by 'gflags'"; # Converted to throw 2023-09-10
   go-thumbnailer = thud; # Added 2023-09-21
+  go-upower-notify = upower-notify; # Added 2024-07-21
   gocode = throw "'gocode' has been removed as the upstream project was archived. 'gopls' is suggested as replacement"; # Added 2023-12-26
   govendor = throw "'govendor' has been removed as it is no longer maintained upstream, please use Go modules instead"; # Added 2023-12-26
   gometer = throw "gometer has been removed from nixpkgs because goLance stopped offering Linux support"; # Added 2023-02-10
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b7c3eb7032b7..101db25ea04d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8382,9 +8382,6 @@ with pkgs;
 
   go-sct = callPackage ../tools/X11/go-sct { };
 
-  # rename to upower-notify?
-  go-upower-notify = callPackage ../tools/misc/upower-notify { };
-
   goattracker = callPackage ../applications/audio/goattracker { };
 
   goattracker-stereo = callPackage ../applications/audio/goattracker {
