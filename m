From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/23] python3Packages.esp-idf-nvs-partition-gen: init at 1.1.0
Date: Sat, 24 Aug 2024 11:26:39 +0000
Message-ID: <336992.patch.52bf74fb49f6@nixpkgs.nixlore.dev>
In-Reply-To: <336992@nixpkgs.nixlore.dev>
References: <336992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336992/commits/52bf74fb49f68c1407fec955b029a94a3fce33cc
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../esp-idf-nvs-partition-gen/default.nix     | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/esp-idf-nvs-partition-gen/default.nix

diff --git a/pkgs/development/python-modules/esp-idf-nvs-partition-gen/default.nix b/pkgs/development/python-modules/esp-idf-nvs-partition-gen/default.nix
new file mode 100644
index 000000000000..c54caf9551e5
--- /dev/null
+++ b/pkgs/development/python-modules/esp-idf-nvs-partition-gen/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  cryptography,
+}:
+
+buildPythonPackage rec {
+  pname = "esp-idf-nvs-partition-gen";
+  version = "0.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "espressif";
+    repo = "esp-idf-nvs-partition-gen";
+    # has no tags, so use commit "ci: Fix release PyPI GitHub action and bump version"
+    rev = "251d2166ae5dcc95c369ade77b5f6459b657e620";
+    hash = "sha256-fFNqv3AJPthKfnvHC2Rt0lpVTYqY06z6RjHu0bREKY8=";
+  };
+
+  nativeBuildInputs = [ setuptools ];
+
+  propagatedBuildInputs = [ cryptography ];
+
+  pythonImportsCheck = [ "esp_idf_nvs_partition_gen" ];
+
+  meta = {
+    description = "NVS Partition Generator tool";
+    homepage = "https://github.com/espressif/esp-idf-nvs-partition-gen";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ nim65s ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e7e857083913..1dc4999c7ba0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4020,6 +4020,8 @@ self: super: with self; {
 
   esp-idf-monitor = callPackage ../development/python-modules/esp-idf-monitor { };
 
+  esp-idf-nvs-partition-gen = callPackage ../development/python-modules/esp-idf-nvs-partition-gen { };
+
   esp-idf-panic-decoder = callPackage ../development/python-modules/esp-idf-panic-decoder { };
 
   espeak-phonemizer = callPackage ../development/python-modules/espeak-phonemizer { };
