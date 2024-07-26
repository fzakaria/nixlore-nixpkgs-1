From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.vfblib: init at 0.7.0
Date: Fri, 26 Jul 2024 06:26:56 +0000
Message-ID: <330084.patch.e8fd0cf3f66f@nixpkgs.nixlore.dev>
In-Reply-To: <330084@nixpkgs.nixlore.dev>
References: <330084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330084/commits/e8fd0cf3f66f928feb3fc5ef83d9ded5d14d7f4e
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/vfblib/default.nix         | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/vfblib/default.nix

diff --git a/pkgs/development/python-modules/vfblib/default.nix b/pkgs/development/python-modules/vfblib/default.nix
new file mode 100644
index 000000000000..81f0ac7c95fe
--- /dev/null
+++ b/pkgs/development/python-modules/vfblib/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  fetchFromGitHub,
+  gitUpdater,
+  buildPythonPackage,
+  pytestCheckHook,
+  setuptools,
+  fonttools,
+  typing-extensions,
+  ufonormalizer,
+  ufolib2,
+  defcon,
+}:
+
+buildPythonPackage rec {
+  pname = "vfblib";
+  version = "0.7.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "LucasFonts";
+    repo = "vfbLib";
+    rev = "v${version}";
+    hash = "sha256-1F7Em3qX5QKHaGDYVfEOHwYu3PxZUWboe67Hgitvebc=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    fonttools
+    typing-extensions
+    ufonormalizer
+    ufolib2
+    defcon
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "vfbLib" ];
+
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
+  meta = with lib; {
+    description = "Converter and deserializer for FontLab Studio 5 VFB files";
+    homepage = "https://github.com/LucasFonts/vfbLib";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ jopejoe1 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7c5ac7cbb3fc..71226ab320d0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17027,6 +17027,8 @@ self: super: with self; {
 
   veryprettytable = callPackage ../development/python-modules/veryprettytable { };
 
+  vfblib = callPackage ../development/python-modules/vfblib { };
+
   vg = callPackage ../development/python-modules/vg { };
 
   vharfbuzz = callPackage ../development/python-modules/vharfbuzz { };
