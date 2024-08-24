From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/23] python3Packages.esp-idf-size: init at 1.5.0
Date: Sat, 24 Aug 2024 11:26:40 +0000
Message-ID: <336992.patch.fba5b5486cdd@nixpkgs.nixlore.dev>
In-Reply-To: <336992@nixpkgs.nixlore.dev>
References: <336992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336992/commits/fba5b5486cdd9310e1da4169d6ed46d4a394478f
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/esp-idf-size/default.nix   | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/esp-idf-size/default.nix

diff --git a/pkgs/development/python-modules/esp-idf-size/default.nix b/pkgs/development/python-modules/esp-idf-size/default.nix
new file mode 100644
index 000000000000..d13fe1edc6ba
--- /dev/null
+++ b/pkgs/development/python-modules/esp-idf-size/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pyyaml,
+  rich,
+}:
+
+buildPythonPackage rec {
+  pname = "esp-idf-size";
+  version = "1.5.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "espressif";
+    repo = "esp-idf-size";
+    rev = "v${version}";
+    hash = "sha256-a01OYlHY/0ujcSW+X2GJPRQvmDWhSW9RPQS/KK4bisY=";
+  };
+
+  build-system = [ setuptools ];
+
+  propagatedBuildInputs = [
+    pyyaml
+    rich
+  ];
+
+  pythonImportsCheck = [ "esp_idf_size" ];
+
+  meta = {
+    description = "explore statically allocated RAM used by the final binary firmware image";
+    homepage = "https://github.com/espressif/esp-idf-size";
+    changelog = "https://github.com/espressif/esp-idf-size/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ nim65s ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1dc4999c7ba0..ecde466a15a2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4024,6 +4024,8 @@ self: super: with self; {
 
   esp-idf-panic-decoder = callPackage ../development/python-modules/esp-idf-panic-decoder { };
 
+  esp-idf-size = callPackage ../development/python-modules/esp-idf-size { };
+
   espeak-phonemizer = callPackage ../development/python-modules/espeak-phonemizer { };
 
   esper = callPackage ../development/python-modules/esper { };
