From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/23] python3Packages.esp-idf-monitor: init at 1.4.0
Date: Sat, 24 Aug 2024 11:26:37 +0000
Message-ID: <336992.patch.ecb66fe745ff@nixpkgs.nixlore.dev>
In-Reply-To: <336992@nixpkgs.nixlore.dev>
References: <336992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336992/commits/ecb66fe745ff4b8233efb4a5f97902d7bbd56411
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../esp-idf-monitor/default.nix               | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +-
 2 files changed, 43 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/esp-idf-monitor/default.nix

diff --git a/pkgs/development/python-modules/esp-idf-monitor/default.nix b/pkgs/development/python-modules/esp-idf-monitor/default.nix
new file mode 100644
index 000000000000..f1cba9247c70
--- /dev/null
+++ b/pkgs/development/python-modules/esp-idf-monitor/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  esp-coredump,
+  esp-idf-panic-decoder,
+  pyserial,
+}:
+
+buildPythonPackage rec {
+  pname = "esp-idf-monitor";
+  version = "1.4.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "espressif";
+    repo = "esp-idf-monitor";
+    rev = "v${version}";
+    hash = "sha256-TMs0X9//UCIgb+tZ0pPIcWFFjse40DL1Dghbu4Am4aM=";
+  };
+
+  build-system = [ setuptools ];
+
+  propagatedBuildInputs = [
+    esp-coredump
+    esp-idf-panic-decoder
+    pyserial
+  ];
+
+  pythonImportsCheck = [ "esp_idf_monitor" ];
+
+  meta = {
+    description = "serial communication input and output in ESP-IDF projects";
+    homepage = "https://github.com/espressif/esp-idf-monitor";
+    changelog = "https://github.com/espressif/esp-idf-monitor/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ nim65s ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 614481068562..0fa62e9fdc15 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4015,9 +4015,11 @@ self: super: with self; {
   esig = callPackage ../development/python-modules/esig { };
 
   esp-coredump = callPackage ../development/python-modules/esp-coredump { };
-  
+
   esp-idf-kconfig = callPackage ../development/python-modules/esp-idf-kconfig { };
 
+  esp-idf-monitor = callPackage ../development/python-modules/esp-idf-monitor { };
+
   espeak-phonemizer = callPackage ../development/python-modules/espeak-phonemizer { };
 
   esper = callPackage ../development/python-modules/esper { };
