From: "ferres" <justferres@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.openvino-telemetry: init at 2025.1.0
Date: Thu, 01 May 2025 23:18:02 +0000
Message-ID: <403486.patch.15079d0b0789@nixpkgs.nixlore.dev>
In-Reply-To: <403486@nixpkgs.nixlore.dev>
References: <403486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403486/commits/15079d0b0789105589e2422aaf6f173ba4cb306b
X-GitHub-Login: ferrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

required by nncf
---
 .../openvino-telemetry/default.nix            | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/openvino-telemetry/default.nix

diff --git a/pkgs/development/python-modules/openvino-telemetry/default.nix b/pkgs/development/python-modules/openvino-telemetry/default.nix
new file mode 100644
index 000000000000..a10853831554
--- /dev/null
+++ b/pkgs/development/python-modules/openvino-telemetry/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  wheel,
+}:
+
+buildPythonPackage rec {
+  pname = "openvino-telemetry";
+  version = "2025.1.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "openvino_telemetry";
+    inherit version;
+    hash = "sha256-EqKwTNGOg8w9gYuf/1QnSSLhnsokNGFrjz6ykEqctDo=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  pythonImportsCheck = [
+    "openvino_telemetry"
+  ];
+
+  meta = {
+    description = "OpenVINO™ Telemetry package for sending statistics with user's consent, used in combination with other OpenVINO™ packages";
+    homepage = "https://pypi.org/project/openvino-telemetry/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ ferrine ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index abbdf0421c2f..d1aefbcc94be 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10498,6 +10498,8 @@ self: super: with self; {
     openvino-native = pkgs.openvino.override { python3Packages = self; };
   };
 
+  openvino-telemetry = callPackage ../development/python-modules/openvino-telemetry { };
+
   openwebifpy = callPackage ../development/python-modules/openwebifpy { };
 
   openwrt-luci-rpc = callPackage ../development/python-modules/openwrt-luci-rpc { };
