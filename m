From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] zenoh-plugin-mqtt: init at 1.1.0
Date: Fri, 13 Dec 2024 09:59:50 +0000
Message-ID: <364855.patch.b21706aeb4c0@nixpkgs.nixlore.dev>
In-Reply-To: <364855@nixpkgs.nixlore.dev>
References: <364855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364855/commits/b21706aeb4c02f27cd3162b37aec2040564be548
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zenoh-plugin-mqtt/package.nix | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/ze/zenoh-plugin-mqtt/package.nix

diff --git a/pkgs/by-name/ze/zenoh-plugin-mqtt/package.nix b/pkgs/by-name/ze/zenoh-plugin-mqtt/package.nix
new file mode 100644
index 000000000000..55caabff898d
--- /dev/null
+++ b/pkgs/by-name/ze/zenoh-plugin-mqtt/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "zenoh-plugin-mqtt";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "eclipse-zenoh";
+    repo = "zenoh-plugin-mqtt";
+    tag = version;
+    hash = "sha256-GsYT46mBsvvSW3BG2stVpERvelbRIiUaWTco39IY6/A=";
+  };
+
+  cargoHash = "sha256-8q8pMUMciB8cPSpkeu9sjGJm6DxXicd0k/NJ+1uz4VU=";
+
+  meta = {
+    description = "A Zenoh plug-in that allows to integrate and/or route MQTT pub/sub with Eclipse Zenoh";
+    homepage = "https://github.com/eclipse-zenoh/zenoh-plugin-mqtt";
+    license = with lib.licenses; [
+      epl20
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ markuskowa ];
+    platforms = lib.platforms.linux;
+    mainProgram = "zenoh-bridge-mqtt";
+  };
+}
