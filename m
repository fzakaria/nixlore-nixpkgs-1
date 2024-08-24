From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/23] python3Packages.esp-coredump: init at 1.11.0
Date: Sat, 24 Aug 2024 11:26:34 +0000
Message-ID: <336992.patch.f5620ee954d0@nixpkgs.nixlore.dev>
In-Reply-To: <336992@nixpkgs.nixlore.dev>
References: <336992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336992/commits/f5620ee954d0bf948ebf3e9a8a2bad5a107b4458
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/esp-coredump/default.nix   | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/esp-coredump/default.nix

diff --git a/pkgs/development/python-modules/esp-coredump/default.nix b/pkgs/development/python-modules/esp-coredump/default.nix
new file mode 100644
index 000000000000..39831e06e1c3
--- /dev/null
+++ b/pkgs/development/python-modules/esp-coredump/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchpatch,
+  setuptools,
+  construct,
+  esptool,
+  pygdbmi,
+}:
+
+buildPythonPackage rec {
+  pname = "esp-coredump";
+  version = "1.11.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "espressif";
+    repo = "esp-coredump";
+    rev = "v${version}";
+    hash = "sha256-yrt/45+vF0YY3D0fK71R/g4Bg2/Qi8SaxbC3Ztkxobo=";
+  };
+
+  patches = [
+    # This was merged upstream and can be removed on next release
+    (fetchpatch {
+      name = "replace-distutils-with-shutil.patch";
+      url = "https://github.com/espressif/esp-coredump/pull/10/commits/d45c2e7fa98e771d9b22e6fc74e6e5d32dab20a7.patch";
+      hash = "sha256-/ufaBFX0Dr+7liz/QxO1NKQNUpZZagVVwx45OkV1W0Q=";
+    })
+  ];
+
+  build-system = [ setuptools ];
+
+  propagatedBuildInputs = [
+    construct
+    esptool
+    pygdbmi
+  ];
+
+  pythonImportsCheck = [ "esp_coredump" ];
+
+  meta = {
+    description = "help users to retrieve and analyse core dumps";
+    homepage = "https://github.com/espressif/esp-coredump";
+    changelog = "https://github.com/espressif/esp-coredump/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ nim65s ];
+    mainProgram = "esp-coredump";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 015db19809fc..97660887b83d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4014,6 +4014,8 @@ self: super: with self; {
 
   esig = callPackage ../development/python-modules/esig { };
 
+  esp-coredump = callPackage ../development/python-modules/esp-coredump { };
+
   espeak-phonemizer = callPackage ../development/python-modules/espeak-phonemizer { };
 
   esper = callPackage ../development/python-modules/esper { };
