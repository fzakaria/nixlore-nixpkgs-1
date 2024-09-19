From: "scrufulufugus" <smonson@irbash.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] system76-power: migrate to pkgs/by-name format
Date: Thu, 19 Sep 2024 01:37:58 +0000
Message-ID: <342921.patch.8386ef9037db@nixpkgs.nixlore.dev>
In-Reply-To: <342921@nixpkgs.nixlore.dev>
References: <342921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342921/commits/8386ef9037db5a9523999f679e5afa0791a4cf3f
X-GitHub-Login: sjmonson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/system76-power/package.nix    | 33 +++++++++++++++++++
 .../linux/system76-power/default.nix          | 33 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 33 insertions(+), 35 deletions(-)
 create mode 100644 pkgs/by-name/sy/system76-power/package.nix
 delete mode 100644 pkgs/os-specific/linux/system76-power/default.nix

diff --git a/pkgs/by-name/sy/system76-power/package.nix b/pkgs/by-name/sy/system76-power/package.nix
new file mode 100644
index 000000000000..850fac9f6c72
--- /dev/null
+++ b/pkgs/by-name/sy/system76-power/package.nix
@@ -0,0 +1,33 @@
+{ pkg-config, libusb1, dbus, lib, rustPlatform, fetchFromGitHub }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "system76-power";
+  version = "1.1.23";
+
+  src = fetchFromGitHub {
+    owner = "pop-os";
+    repo = "system76-power";
+    rev = version;
+    sha256 = "sha256-RuYDG4eZE599oa04xUR+W5B3/IPOpQUss1x7hzoydUQ=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ dbus libusb1 ];
+
+  cargoHash = "sha256-Vps02ZRVmeOQ8jDFZJYAUb502MhqY+2YV2W1/9XGY+0=";
+
+  postInstall = ''
+    install -D -m 0644 data/com.system76.PowerDaemon.conf $out/etc/dbus-1/system.d/com.system76.PowerDaemon.conf
+    install -D -m 0644 data/com.system76.PowerDaemon.policy $out/share/polkit-1/actions/com.system76.PowerDaemon.policy
+    install -D -m 0644 data/com.system76.PowerDaemon.xml $out/share/dbus-1/interfaces/com.system76.PowerDaemon.xml
+  '';
+
+  meta = with lib; {
+    description = "System76 Power Management";
+    mainProgram = "system76-power";
+    homepage = "https://github.com/pop-os/system76-power";
+    license = licenses.gpl3Plus;
+    platforms = [ "i686-linux" "x86_64-linux" ];
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/os-specific/linux/system76-power/default.nix b/pkgs/os-specific/linux/system76-power/default.nix
deleted file mode 100644
index 850fac9f6c72..000000000000
--- a/pkgs/os-specific/linux/system76-power/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ pkg-config, libusb1, dbus, lib, rustPlatform, fetchFromGitHub }:
-
-rustPlatform.buildRustPackage rec {
-  pname = "system76-power";
-  version = "1.1.23";
-
-  src = fetchFromGitHub {
-    owner = "pop-os";
-    repo = "system76-power";
-    rev = version;
-    sha256 = "sha256-RuYDG4eZE599oa04xUR+W5B3/IPOpQUss1x7hzoydUQ=";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ dbus libusb1 ];
-
-  cargoHash = "sha256-Vps02ZRVmeOQ8jDFZJYAUb502MhqY+2YV2W1/9XGY+0=";
-
-  postInstall = ''
-    install -D -m 0644 data/com.system76.PowerDaemon.conf $out/etc/dbus-1/system.d/com.system76.PowerDaemon.conf
-    install -D -m 0644 data/com.system76.PowerDaemon.policy $out/share/polkit-1/actions/com.system76.PowerDaemon.policy
-    install -D -m 0644 data/com.system76.PowerDaemon.xml $out/share/dbus-1/interfaces/com.system76.PowerDaemon.xml
-  '';
-
-  meta = with lib; {
-    description = "System76 Power Management";
-    mainProgram = "system76-power";
-    homepage = "https://github.com/pop-os/system76-power";
-    license = licenses.gpl3Plus;
-    platforms = [ "i686-linux" "x86_64-linux" ];
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 977517937697..1254d45dda59 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26392,8 +26392,6 @@ with pkgs;
 
   system76-keyboard-configurator = callPackage ../applications/misc/system76-keyboard-configurator { };
 
-  system76-power = callPackage ../os-specific/linux/system76-power { };
-
   ocf-resource-agents = callPackage ../os-specific/linux/ocf-resource-agents { };
 
   open-vm-tools-headless = open-vm-tools.override { withX = false; };
