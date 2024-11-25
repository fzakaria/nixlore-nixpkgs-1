From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pyembroidery: init at 1.5.1-unstable-2024-06-06
Date: Mon, 25 Nov 2024 13:42:45 +0000
Message-ID: <358993.patch.221b380ad2b5@nixpkgs.nixlore.dev>
In-Reply-To: <358993@nixpkgs.nixlore.dev>
References: <358993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358993/commits/221b380ad2b5aaf35b71e5f83ab0040c7c332bf0
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyembroidery/default.nix   | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyembroidery/default.nix

diff --git a/pkgs/development/python-modules/pyembroidery/default.nix b/pkgs/development/python-modules/pyembroidery/default.nix
new file mode 100644
index 000000000000..a5830f5a388e
--- /dev/null
+++ b/pkgs/development/python-modules/pyembroidery/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  setuptools,
+  pytestCheckHook,
+}:
+let
+  pname = "pyembroidery";
+
+  # Mysteriously, the latest version published on PyPI has the version of 1.5.1,
+  # but the latest GitHub version stopped at 1.2.39. Further more Ink/Stitch requires the .exceptions
+  # module which is absent from the PyPI release.
+  # I guess this is *technically* the correct version name, but... yikes.
+  version = "1.5.1-unstable-2024-06-26";
+in
+buildPythonPackage {
+  inherit pname version;
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "inkstitch";
+    repo = "pyembroidery";
+    rev = "b603b8d2b2bf91b5b0823a8a619562de5fd756e7";
+    hash = "sha256-cnWQ/ZScdXTFMLHdceyCLjgEkcwv3KuZHwXWlsYCcBA=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  pythonImportsCheck = [
+    "pyembroidery"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  # Failed assertions.
+  # See https://github.com/inkstitch/pyembroidery/issues/108
+  disabledTests = [
+    "test_generic_write_gcode"
+    "test_jef_trims_commands"
+  ];
+
+  meta = {
+    description = "Python library for the reading and writing of embroidery files";
+    homepage = "https://github.com/inkstitch/pyembroidery";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ pluiedev ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 62a1df04f4d3..5cb67e1969a2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10170,6 +10170,8 @@ self: super: with self; {
 
   pybars3 = callPackage ../development/python-modules/pybars3 { };
 
+  pyembroidery = callPackage ../development/python-modules/pyembroidery { };
+
   pymeta3 = callPackage ../development/python-modules/pymeta3 { };
 
   pypemicro = callPackage ../development/python-modules/pypemicro { };
