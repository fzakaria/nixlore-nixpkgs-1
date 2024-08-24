From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/23] python3Packages.esp-idf-panic-decoder: init at 1.1.0
Date: Sat, 24 Aug 2024 11:26:38 +0000
Message-ID: <336992.patch.92e0fdbb69fe@nixpkgs.nixlore.dev>
In-Reply-To: <336992@nixpkgs.nixlore.dev>
References: <336992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336992/commits/92e0fdbb69fe57fdd6ec919e455fe0ac54d159f5
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../esp-idf-panic-decoder/default.nix         | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/esp-idf-panic-decoder/default.nix

diff --git a/pkgs/development/python-modules/esp-idf-panic-decoder/default.nix b/pkgs/development/python-modules/esp-idf-panic-decoder/default.nix
new file mode 100644
index 000000000000..b7f49457d1e1
--- /dev/null
+++ b/pkgs/development/python-modules/esp-idf-panic-decoder/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pyelftools,
+}:
+
+buildPythonPackage rec {
+  pname = "esp-idf-panic-decoder";
+  version = "1.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "espressif";
+    repo = "esp-idf-panic-decoder";
+    rev = "v${version}";
+    hash = "sha256-5KeYX5kNWopkLorh6rLZ4YeZYPjROJ+dQzI8tPsVUa4=";
+  };
+
+  build-system = [ setuptools ];
+
+  propagatedBuildInputs = [ pyelftools ];
+
+  pythonImportsCheck = [ "esp_idf_panic_decoder" ];
+
+  meta = {
+    description = "parses ESP-IDF panic handler output (registers & stack dump)";
+    homepage = "https://github.com/espressif/esp-idf-panic-decoder";
+    changelog = "https://github.com/espressif/esp-idf-panic-decoder/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ nim65s ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0fa62e9fdc15..e7e857083913 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4020,6 +4020,8 @@ self: super: with self; {
 
   esp-idf-monitor = callPackage ../development/python-modules/esp-idf-monitor { };
 
+  esp-idf-panic-decoder = callPackage ../development/python-modules/esp-idf-panic-decoder { };
+
   espeak-phonemizer = callPackage ../development/python-modules/espeak-phonemizer { };
 
   esper = callPackage ../development/python-modules/esper { };
