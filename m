From: "Kek5chen" <kx@imkx.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.linuxpy: init at 0.20.0
Date: Tue, 05 Nov 2024 13:19:07 +0000
Message-ID: <353823.patch.8fb22f131508@nixpkgs.nixlore.dev>
In-Reply-To: <353823@nixpkgs.nixlore.dev>
References: <353823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353823/commits/8fb22f131508ea58e6b1a5c3039796f036e92e9d
X-GitHub-Login: Kek5chen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/linuxpy/default.nix        | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/linuxpy/default.nix

diff --git a/pkgs/development/python-modules/linuxpy/default.nix b/pkgs/development/python-modules/linuxpy/default.nix
new file mode 100644
index 000000000000..d87bce2598b7
--- /dev/null
+++ b/pkgs/development/python-modules/linuxpy/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pytestCheckHook,
+  setuptools,
+  ward,
+  pythonOlder,
+}:
+
+buildPythonPackage rec {
+  pname = "linuxpy";
+  version = "0.20.0";
+
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-mNWmzl52GEZUEL3q8cP59qxMduG1ijgsvGoD5ddSG94=";
+  };
+
+  pythonImportsCheck = [ "linuxpy" ];
+
+  # Checks depend on WARD testing framework which is broken
+  doCheck = false;
+  nativeCheckInputs = [
+    pytestCheckHook
+    ward
+  ];
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  meta = with lib; {
+    description = "Human friendly interface to Linux subsystems using Python";
+    homepage = "https://github.com/tiagocoutinho/linuxpy";
+    license = licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ kekschen ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 95ba57162dae..b6a4725496b6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7419,6 +7419,8 @@ self: super: with self; {
 
   linuxfd = callPackage ../development/python-modules/linuxfd { };
 
+  linuxpy = callPackage ../development/python-modules/linuxpy { };
+
   lion-pytorch = callPackage ../development/python-modules/lion-pytorch { };
 
   liquidctl = callPackage ../development/python-modules/liquidctl { };
