From: "Allison Bentley" <allison@bentley.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/19] python3Packages.particlespy: init at 0.6.2
Date: Fri, 30 May 2025 21:30:20 +0000
Message-ID: <412482.patch.66ea8775db47@nixpkgs.nixlore.dev>
In-Reply-To: <412482@nixpkgs.nixlore.dev>
References: <412482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412482/commits/66ea8775db47078a6acaf04c85f650fd3b798a0c
X-GitHub-Login: hcenge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/particlespy/default.nix    | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/particlespy/default.nix

diff --git a/pkgs/development/python-modules/particlespy/default.nix b/pkgs/development/python-modules/particlespy/default.nix
new file mode 100644
index 000000000000..4fb9153d99a6
--- /dev/null
+++ b/pkgs/development/python-modules/particlespy/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  hyperspy,
+  exspy,
+  scikit-learn,
+  scikit-image,
+  trackpy,
+  numpy,
+  pyqt5,
+}:
+
+buildPythonPackage rec {
+  pname = "particlespy";
+  version = "0.6.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-EAYoTK7eboIACRBTPybb+KHKcLA04fGzw9lZWKvkIC0=";
+  };
+
+  dependencies = [
+    hyperspy
+    exspy
+    scikit-learn
+    scikit-image
+    trackpy
+    numpy
+    pyqt5
+  ];
+
+  pythonImportsCheck = [ "particlespy.api" ];
+
+  meta = with lib; {
+    description = "Package for analysing particles in electron microscopy data sets";
+    homepage = "https://epsic-dls.github.io/particlespy/index.html";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [
+      classic-ally
+      hcenge
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1c8e5f5b55d5..bb6eba70be24 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10924,6 +10924,8 @@ self: super: with self; {
 
   particle = callPackage ../development/python-modules/particle { };
 
+  particlespy = callPackage ../development/python-modules/particlespy { };
+
   parts = callPackage ../development/python-modules/parts { };
 
   parver = callPackage ../development/python-modules/parver { };
