From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mqtt-randompub: init at 0.2.2
Date: Fri, 29 Nov 2024 10:03:07 +0000
Message-ID: <360094.patch.32d6f520080d@nixpkgs.nixlore.dev>
In-Reply-To: <360094@nixpkgs.nixlore.dev>
References: <360094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360094/commits/32d6f520080da4d61fd49f3d6d1155e26a800d44
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tool that sends random MQTT messages to random topics

https://github.com/fabaff/mqtt-randompub
---
 pkgs/by-name/mq/mqtt-randompub/package.nix | 36 ++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/mq/mqtt-randompub/package.nix

diff --git a/pkgs/by-name/mq/mqtt-randompub/package.nix b/pkgs/by-name/mq/mqtt-randompub/package.nix
new file mode 100644
index 000000000000..033bb53d1ef5
--- /dev/null
+++ b/pkgs/by-name/mq/mqtt-randompub/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "mqtt-randompub";
+  version = "0.2.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "fabaff";
+    repo = "mqtt-randompub";
+    rev = "refs/tags/${version}";
+    hash = "sha256-vAFEVlw9reRP+4Qwywv+cP27SU1c3seL3Z+b/YfUdl8=";
+  };
+
+  build-system = with python3.pkgs; [ setuptools ];
+
+  dependencies = with python3.pkgs; [ paho-mqtt ];
+
+  # Project has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "mqtt_randompub" ];
+
+  meta = {
+    description = "Tool that sends random MQTT messages to random topics";
+    homepage = "https://github.com/fabaff/mqtt-randompub";
+    changelog = "https://github.com/fabaff/mqtt-randompub/blob/${src.rev}/ChangeLog";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "mqtt-randompub";
+  };
+}
