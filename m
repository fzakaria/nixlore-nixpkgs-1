From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.pyvirtualcam: init at 0.11.1
Date: Fri, 23 May 2025 23:50:33 +0000
Message-ID: <410349.patch.2cbefe4becc1@nixpkgs.nixlore.dev>
In-Reply-To: <410349@nixpkgs.nixlore.dev>
References: <410349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410349/commits/2cbefe4becc1fb6f611df2f6f3547153a63bd808
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 .../python-modules/pyvirtualcam/default.nix   | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyvirtualcam/default.nix

diff --git a/pkgs/development/python-modules/pyvirtualcam/default.nix b/pkgs/development/python-modules/pyvirtualcam/default.nix
new file mode 100644
index 000000000000..4027d7de81dc
--- /dev/null
+++ b/pkgs/development/python-modules/pyvirtualcam/default.nix
@@ -0,0 +1,41 @@
+{
+  buildPythonPackage,
+  numpy,
+  pybind11,
+  fetchFromGitHub,
+  python,
+  lib,
+}:
+
+buildPythonPackage rec {
+  pname = "pyvirtualcam";
+  version = "0.11.1";
+
+  src = fetchFromGitHub {
+    owner = "letmaik";
+    repo = "pyvirtualcam";
+    tag = "v${version}";
+    fetchSubmodules = true;
+    hash = "sha256-JG4VlUTix2ZZtGp2hASsH/ZiWPdLbzSsIWg1GidBRTQ=";
+  };
+
+  postPatch = ''
+    export PYTHONPATH=$PYTHONPATH:${python}${python.sitePackages}
+  '';
+
+  pythonImportsCheck = [ "pyvirtualcam._native_linux_v4l2loopback" ];
+
+  propagatedBuildInputs = [
+    numpy
+    pybind11
+  ];
+
+  doCheck = false; # tests depend on a virtual v4l device so can't run on the sandbox
+
+  meta = {
+    description = "Send frames to a virtual camera from Python";
+    homepage = "https://github.com/letmaik/pyvirtualcam";
+    license = lib.licenses.gpl2;
+    maintainers = [ lib.maintainers.lucasew ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 53fa6b61120e..cbedbe9810d5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14588,6 +14588,8 @@ self: super: with self; {
 
   pyvips = callPackage ../development/python-modules/pyvips { inherit (pkgs) vips glib; };
 
+  pyvirtualcam = callPackage ../development/python-modules/pyvirtualcam { };
+
   pyvirtualdisplay = callPackage ../development/python-modules/pyvirtualdisplay { };
 
   pyvis = callPackage ../development/python-modules/pyvis { };
