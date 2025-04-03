From: =?utf-8?q?Joosep_J=C3=A4=C3=A4ger?= <joosep.jaager@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kodi.packages.bluetooth-manager: init at 1.0.4
Date: Thu, 03 Apr 2025 22:37:42 +0000
Message-ID: <395876.patch.73094d81b991@nixpkgs.nixlore.dev>
In-Reply-To: <395876@nixpkgs.nixlore.dev>
References: <395876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395876/commits/73094d81b991391b97ff7a42068779204bdfc172
X-GitHub-Login: Soupstraw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kodi/addons/bluetooth-manager/default.nix | 24 +++++++++++++++++++
 pkgs/top-level/kodi-packages.nix              |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/applications/video/kodi/addons/bluetooth-manager/default.nix

diff --git a/pkgs/applications/video/kodi/addons/bluetooth-manager/default.nix b/pkgs/applications/video/kodi/addons/bluetooth-manager/default.nix
new file mode 100644
index 000000000000..56aa202a11d0
--- /dev/null
+++ b/pkgs/applications/video/kodi/addons/bluetooth-manager/default.nix
@@ -0,0 +1,24 @@
+{
+  buildKodiAddon,
+  fetchFromGitHub,
+  lib,
+}:
+buildKodiAddon rec {
+  pname = "bluetooth-manager";
+  namespace = "script.bluetooth.man";
+  version = "1.0.4";
+
+  src = fetchFromGitHub {
+    owner = "wastis";
+    repo = "BluetoothManager";
+    tag = "v${version}";
+    hash = "sha256-KKaR7rIkflMYU6EDBEcorHQ3t7jsB4Qe6Ikg+eBblkA=";
+  };
+
+  meta = with lib; {
+    description = "Addon that allows to manage bluetooth devices from within a Linux based Kodi";
+    platforms = platforms.all;
+    maintainers = teams.kodi.members;
+    license = licenses.gpl3Plus;
+  };
+}
diff --git a/pkgs/top-level/kodi-packages.nix b/pkgs/top-level/kodi-packages.nix
index 6873c2af19d5..daf7ac4a8ca0 100644
--- a/pkgs/top-level/kodi-packages.nix
+++ b/pkgs/top-level/kodi-packages.nix
@@ -81,6 +81,8 @@ let
 
     arteplussept = callPackage ../applications/video/kodi/addons/arteplussept { };
 
+    bluetooth-manager = callPackage ../applications/video/kodi/addons/bluetooth-manager { };
+
     controller-topology-project =
       callPackage ../applications/video/kodi/addons/controller-topology-project
         { };
