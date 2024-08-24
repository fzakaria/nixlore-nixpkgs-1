From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/23] python3Packages.esp-idf-kconfig: init at 2.3.0
Date: Sat, 24 Aug 2024 11:26:36 +0000
Message-ID: <336992.patch.cafa987fb429@nixpkgs.nixlore.dev>
In-Reply-To: <336992@nixpkgs.nixlore.dev>
References: <336992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336992/commits/cafa987fb42910e08b97c5b6e1b42b495815cbfa
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../esp-idf-kconfig/default.nix               | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/esp-idf-kconfig/default.nix

diff --git a/pkgs/development/python-modules/esp-idf-kconfig/default.nix b/pkgs/development/python-modules/esp-idf-kconfig/default.nix
new file mode 100644
index 000000000000..837d8744a141
--- /dev/null
+++ b/pkgs/development/python-modules/esp-idf-kconfig/default.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "esp-idf-kconfig";
+  version = "2.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "espressif";
+    repo = "esp-idf-kconfig";
+    rev = "v${version}";
+    hash = "sha256-aZUSl4Q++GTxnS7/V+p1rcpdGbTAMLXBvUJ3Cmb5DJg=";
+  };
+
+  nativeBuildInputs = [ setuptools ];
+
+  pythonImportsCheck = [ "esp_idf_kconfig" ];
+
+  meta = {
+    description = "enable espressif project configuration using the kconfig language";
+    homepage = "https://github.com/espressif/esp-idf-kconfig";
+    changelog = "https://github.com/espressif/esp-idf-kconfig/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ nim65s ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7090be24f4e4..614481068562 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4015,6 +4015,8 @@ self: super: with self; {
   esig = callPackage ../development/python-modules/esig { };
 
   esp-coredump = callPackage ../development/python-modules/esp-coredump { };
+  
+  esp-idf-kconfig = callPackage ../development/python-modules/esp-idf-kconfig { };
 
   espeak-phonemizer = callPackage ../development/python-modules/espeak-phonemizer { };
 
