From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zigbee2mqtt: make an alias for zigbee2mqtt_1
Date: Sun, 05 Jan 2025 03:48:26 +0000
Message-ID: <371053.patch.aab8e49e975c@nixpkgs.nixlore.dev>
In-Reply-To: <371053@nixpkgs.nixlore.dev>
References: <371053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371053/commits/aab8e49e975cf6e0d47c9730c87650d4960cf5d8
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zi/zigbee2mqtt/package.nix   | 52 +----------------------
 pkgs/by-name/zi/zigbee2mqtt_1/package.nix | 51 ++++++++++++++++++++++
 2 files changed, 52 insertions(+), 51 deletions(-)
 create mode 100644 pkgs/by-name/zi/zigbee2mqtt_1/package.nix

diff --git a/pkgs/by-name/zi/zigbee2mqtt/package.nix b/pkgs/by-name/zi/zigbee2mqtt/package.nix
index 71d7e9501db8..98fdf5d53619 100644
--- a/pkgs/by-name/zi/zigbee2mqtt/package.nix
+++ b/pkgs/by-name/zi/zigbee2mqtt/package.nix
@@ -1,51 +1 @@
-{
-  lib,
-  stdenv,
-  buildNpmPackage,
-  fetchFromGitHub,
-  systemdMinimal,
-  nixosTests,
-  nix-update-script,
-  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdMinimal,
-}:
-
-buildNpmPackage rec {
-  pname = "zigbee2mqtt";
-  version = "1.42.0";
-
-  src = fetchFromGitHub {
-    owner = "Koenkk";
-    repo = "zigbee2mqtt";
-    rev = version;
-    hash = "sha256-/7mZrf3FyIliCzsy6yzVRJYMy4bViphYi81UY43iO98=";
-  };
-
-  npmDepsHash = "sha256-heqTYLC+TQPQ2dc5MrVdvJeNqrygC4tUgkLcfKvlYvE=";
-
-  buildInputs = lib.optionals withSystemd [
-    systemdMinimal
-  ];
-
-  npmFlags = lib.optionals (!withSystemd) [ "--omit=optional" ];
-
-  passthru.tests.zigbee2mqtt = nixosTests.zigbee2mqtt;
-  passthru.updateScript = nix-update-script { };
-
-  meta = with lib; {
-    changelog = "https://github.com/Koenkk/zigbee2mqtt/releases/tag/${version}";
-    description = "Zigbee to MQTT bridge using zigbee-shepherd";
-    homepage = "https://github.com/Koenkk/zigbee2mqtt";
-    license = licenses.gpl3;
-    longDescription = ''
-      Allows you to use your Zigbee devices without the vendor's bridge or gateway.
-
-      It bridges events and allows you to control your Zigbee devices via MQTT.
-      In this way you can integrate your Zigbee devices with whatever smart home infrastructure you are using.
-    '';
-    maintainers = with maintainers; [
-      sweber
-      hexa
-    ];
-    mainProgram = "zigbee2mqtt";
-  };
-}
+{ zigbee2mqtt_1 }: zigbee2mqtt_1
diff --git a/pkgs/by-name/zi/zigbee2mqtt_1/package.nix b/pkgs/by-name/zi/zigbee2mqtt_1/package.nix
new file mode 100644
index 000000000000..71d7e9501db8
--- /dev/null
+++ b/pkgs/by-name/zi/zigbee2mqtt_1/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  buildNpmPackage,
+  fetchFromGitHub,
+  systemdMinimal,
+  nixosTests,
+  nix-update-script,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdMinimal,
+}:
+
+buildNpmPackage rec {
+  pname = "zigbee2mqtt";
+  version = "1.42.0";
+
+  src = fetchFromGitHub {
+    owner = "Koenkk";
+    repo = "zigbee2mqtt";
+    rev = version;
+    hash = "sha256-/7mZrf3FyIliCzsy6yzVRJYMy4bViphYi81UY43iO98=";
+  };
+
+  npmDepsHash = "sha256-heqTYLC+TQPQ2dc5MrVdvJeNqrygC4tUgkLcfKvlYvE=";
+
+  buildInputs = lib.optionals withSystemd [
+    systemdMinimal
+  ];
+
+  npmFlags = lib.optionals (!withSystemd) [ "--omit=optional" ];
+
+  passthru.tests.zigbee2mqtt = nixosTests.zigbee2mqtt;
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    changelog = "https://github.com/Koenkk/zigbee2mqtt/releases/tag/${version}";
+    description = "Zigbee to MQTT bridge using zigbee-shepherd";
+    homepage = "https://github.com/Koenkk/zigbee2mqtt";
+    license = licenses.gpl3;
+    longDescription = ''
+      Allows you to use your Zigbee devices without the vendor's bridge or gateway.
+
+      It bridges events and allows you to control your Zigbee devices via MQTT.
+      In this way you can integrate your Zigbee devices with whatever smart home infrastructure you are using.
+    '';
+    maintainers = with maintainers; [
+      sweber
+      hexa
+    ];
+    mainProgram = "zigbee2mqtt";
+  };
+}
