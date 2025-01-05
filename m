From: "Alex Martens" <alex@thinglab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinxext-rediraffe: init at 0.2.7
Date: Sun, 05 Jan 2025 06:07:34 +0000
Message-ID: <371065.patch.fae52c1c1274@nixpkgs.nixlore.dev>
In-Reply-To: <371065@nixpkgs.nixlore.dev>
References: <371065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371065/commits/fae52c1c1274700df879a7d9cfebf02ed2a41bca
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sphinxext-rediraffe/default.nix           | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/sphinxext-rediraffe/default.nix

diff --git a/pkgs/development/python-modules/sphinxext-rediraffe/default.nix b/pkgs/development/python-modules/sphinxext-rediraffe/default.nix
new file mode 100644
index 000000000000..9e80cea5e725
--- /dev/null
+++ b/pkgs/development/python-modules/sphinxext-rediraffe/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  sphinx,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "sphinxext-rediraffe";
+  version = "0.2.7";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "wpilibsuite";
+    repo = "sphinxext-rediraffe";
+    tag = "v${version}";
+    hash = "sha256-g+GD1ApD26g6PwPOH/ir7aaEgH+n1QQYSr9QizYrmug=";
+  };
+
+  postPatch = ''
+    # Fixes "packaging.version.InvalidVersion: Invalid version: 'main'"
+    substituteInPlace setup.py \
+      --replace-fail 'version = "main"' 'version = "${version}"'
+  '';
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    sphinx
+  ];
+
+  # tests require seleniumbase which is not currently in nixpkgs
+  doCheck = false;
+
+  pythonImportsCheck = [ "sphinxext.rediraffe" ];
+
+  pythonNamespaces = [ "sphinxext" ];
+
+  meta = {
+    description = "Sphinx extension to redirect files";
+    homepage = "https://github.com/wpilibsuite/sphinxext-rediraffe";
+    changelog = "https://github.com/wpilibsuite/sphinxext-rediraffe/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.newam ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ada9268c90d1..084cd2693488 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15766,6 +15766,8 @@ self: super: with self; {
 
   sphinxext-opengraph = callPackage ../development/python-modules/sphinxext-opengraph { };
 
+  sphinxext-rediraffe = callPackage ../development/python-modules/sphinxext-rediraffe { };
+
   spidev = callPackage ../development/python-modules/spidev { };
 
   splinter = callPackage ../development/python-modules/splinter { };
