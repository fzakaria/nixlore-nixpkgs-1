From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] zenoh-backend-influxdb: init at 1.1.0
Date: Fri, 13 Dec 2024 09:59:48 +0000
Message-ID: <364855.patch.6ed895d5553e@nixpkgs.nixlore.dev>
In-Reply-To: <364855@nixpkgs.nixlore.dev>
References: <364855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364855/commits/6ed895d5553ebdf1696244bee9b44664ec2cd710
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ze/zenoh-backend-influxdb/package.nix     | 30 +++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/ze/zenoh-backend-influxdb/package.nix

diff --git a/pkgs/by-name/ze/zenoh-backend-influxdb/package.nix b/pkgs/by-name/ze/zenoh-backend-influxdb/package.nix
new file mode 100644
index 000000000000..0da5f92644e2
--- /dev/null
+++ b/pkgs/by-name/ze/zenoh-backend-influxdb/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "zenoh-backend-influxdb";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "eclipse-zenoh";
+    repo = "zenoh-backend-influxdb";
+    tag = version;
+    hash = "sha256-VQoJO+9DYDkIKTTqLy/i2uBeFPuXO2Y0NnYrJTa1tvc=";
+  };
+
+  cargoHash = "sha256-kaaOcRDqqZvVNfCuIKYJAPK+KLUE41/1R/Cih4cpVjw=";
+
+  meta = {
+    description = "Backend and Storages for zenoh using InfluxDB";
+    homepage = "https://github.com/eclipse-zenoh/zenoh-backend-influxdb";
+    license = with lib.licenses; [
+      epl20
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ markuskowa ];
+    platforms = lib.platforms.linux;
+  };
+}
