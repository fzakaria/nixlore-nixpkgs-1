From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hebi: init at 2.7.9
Date: Mon, 28 Oct 2024 02:52:20 +0000
Message-ID: <351799.patch.40e8e7a4671f@nixpkgs.nixlore.dev>
In-Reply-To: <351799@nixpkgs.nixlore.dev>
References: <351799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351799/commits/40e8e7a4671f3bdb9d7168d30c472f8c13b093b2
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hebi-py/default.nix        | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/hebi-py/default.nix

diff --git a/pkgs/development/python-modules/hebi-py/default.nix b/pkgs/development/python-modules/hebi-py/default.nix
new file mode 100644
index 000000000000..1a499724a11a
--- /dev/null
+++ b/pkgs/development/python-modules/hebi-py/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  python,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  numpy,
+  patchelfUnstable,
+  pyyaml,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "hebi-py";
+  version = "2.7.9";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "hebi-py";
+    inherit (finalAttrs) version;
+    hash = "sha256-7B0oxG1CVDTUVDFTJpuYvaCj+HnCL/2zmsD33W4nTLs=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+  build-system = [
+    setuptools
+    patchelfUnstable # Depends on --clear-execstack which is not in any tagged release yet
+  ];
+  dependencies = [
+    numpy
+    pyyaml
+  ];
+
+  doCheck = false; # no tests
+
+  postFixup = ''
+    for lib in $out/${python.sitePackages}/hebi/lib/linux_x86_64/libhebi.so*; do
+      patchelf --clear-execstack "$lib"
+    done
+  '';
+
+  pythonImportsCheck = [ "hebi" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Python library for the Hebi Robotics API";
+    homepage = "https://docs.hebi.us/";
+    license = lib.licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [ pandapip1 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 03d1906efcd4..a323a7f0c47a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7192,6 +7192,8 @@ self: super: with self; {
 
   hebg = callPackage ../development/python-modules/hebg { };
 
+  hebi-py = callPackage ../development/python-modules/hebi-py { };
+
   hegel-ip-client = callPackage ../development/python-modules/hegel-ip-client { };
 
   helion = callPackage ../development/python-modules/helion { };
