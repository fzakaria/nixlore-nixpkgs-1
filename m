From: "Chris Dombroski" <cdombroski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zwave-js-ui: init at 9.27.8
Date: Thu, 22 Aug 2024 21:05:54 +0000
Message-ID: <336623.patch.a322c9280a96@nixpkgs.nixlore.dev>
In-Reply-To: <336623@nixpkgs.nixlore.dev>
References: <336623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336623/commits/a322c9280a96012e3e759e2e4534ed6e5e2b3699
X-GitHub-Login: cdombroski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #230686
---
 pkgs/by-name/zw/zwave-js-ui/package.nix | 31 +++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/zw/zwave-js-ui/package.nix

diff --git a/pkgs/by-name/zw/zwave-js-ui/package.nix b/pkgs/by-name/zw/zwave-js-ui/package.nix
new file mode 100644
index 000000000000..7beef4bad52c
--- /dev/null
+++ b/pkgs/by-name/zw/zwave-js-ui/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nixosTests,
+}:
+
+buildNpmPackage rec {
+  pname = "zwave-js-ui";
+  version = "9.27.8";
+
+  src = fetchFromGitHub {
+    owner = "zwave-js";
+    repo = "zwave-js-ui";
+    tag = "v${version}";
+    hash = "sha256-6Twyzt2BMozph39GMG3JghA54LYi40c1+WfSbAAO2oM=";
+  };
+  npmDepsHash = "sha256-2cDuRCxyn/wNgZks2Qg+iwqRX8CVRz8qVYh4ZlCR55I=";
+
+  passthru.tests.zwave-js-ui = nixosTests.zwave-js-ui;
+
+  meta = {
+    description = "Full featured Z-Wave Control Panel and MQTT Gateway";
+    homepage = "https://zwave-js.github.io/zwave-js-ui/";
+    license = lib.licenses.mit;
+    downloadPage = "https://github.com/zwave-js/zwave-js-ui/releases";
+    changelog = "https://github.com/zwave-js/zwave-js-ui/blob/v${version}/CHANGELOG.md";
+    mainProgram = "zwave-js-ui";
+    maintainers = with lib.maintainers; [ cdombroski ];
+  };
+}
