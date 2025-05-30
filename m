From: "Allison Bentley" <allison@bentley.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/19] python3Packages.scikit-optimize: init at 0.10.2
Date: Fri, 30 May 2025 21:30:23 +0000
Message-ID: <412482.patch.816b73abc483@nixpkgs.nixlore.dev>
In-Reply-To: <412482@nixpkgs.nixlore.dev>
References: <412482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412482/commits/816b73abc483267aa27a7a4052979e72d7d3edec
X-GitHub-Login: hcenge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../scikit-optimize/default.nix               | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/scikit-optimize/default.nix

diff --git a/pkgs/development/python-modules/scikit-optimize/default.nix b/pkgs/development/python-modules/scikit-optimize/default.nix
new file mode 100644
index 000000000000..18dc77893861
--- /dev/null
+++ b/pkgs/development/python-modules/scikit-optimize/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  setuptools,
+
+  joblib,
+  pyaml,
+  numpy,
+  scipy,
+  scikit-learn,
+  packaging,
+}:
+
+buildPythonPackage rec {
+  pname = "scikit-optimize";
+  version = "0.10.2";
+
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "holgern";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-C/0JqPiYgNegoH0v36cSvSgAo6pjb1nqFIOi3/9Whl0=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    joblib
+    pyaml
+    numpy
+    scipy
+    scikit-learn
+    packaging
+  ];
+
+  pythonImportsCheck = [ "skopt" ];
+
+  meta = with lib; {
+    description = "Also known as skopt. A simple and efficient library for optimizing (very) expensive and noisy black-box functions";
+    homepage = "https://github.com/holgern/scikit-optimize";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [
+      classic-ally
+      hcenge
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4a5cbed58927..bcb89dc6038d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15648,6 +15648,8 @@ self: super: with self; {
 
   scikit-misc = callPackage ../development/python-modules/scikit-misc { };
 
+  scikit-optimize = callPackage ../development/python-modules/scikit-optimize { };
+
   scikit-posthocs = callPackage ../development/python-modules/scikit-posthocs { };
 
   scikit-rf = callPackage ../development/python-modules/scikit-rf { };
