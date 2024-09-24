From: "Roshan Kumar" <roshaen09@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.ngs-tools, python312Packages.ngs-tools: init at 1.8.5
Date: Tue, 24 Sep 2024 16:05:32 +0000
Message-ID: <344240.patch.717e1a409d60@nixpkgs.nixlore.dev>
In-Reply-To: <344240@nixpkgs.nixlore.dev>
References: <344240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344240/commits/717e1a409d60fbd3d3f1f6d2641bfa3f5a1077c4
X-GitHub-Login: youhaveme9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ngs-tools/default.nix      | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/ngs-tools/default.nix

diff --git a/pkgs/development/python-modules/ngs-tools/default.nix b/pkgs/development/python-modules/ngs-tools/default.nix
new file mode 100644
index 000000000000..a4fe3d3e5314
--- /dev/null
+++ b/pkgs/development/python-modules/ngs-tools/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  joblib,
+  numba,
+  numpy,
+  pysam,
+  shortuuid,
+  tqdm,
+  typing-extensions,
+  setuptools-scm,
+}:
+
+buildPythonPackage rec {
+  pname = "ngs-tools";
+  version = "1.8.5";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "OA4jahAcWxrDwPzbzJCKIQF5tu8qk/vqn06w7C7cHeA=";
+  };
+
+  propagatedBuildInputs = [
+    joblib
+    numba
+    numpy
+    pysam
+    shortuuid
+    tqdm
+    typing-extensions
+  ];
+
+  nativeBuildInputs = [ setuptools-scm ];
+  pythonImportsCheck = [ "ngs_tools" ];
+
+  meta = {
+    homepage = "https://github.com/Lioscro/ngs-tools";
+    description = "Reusable tools for working with next-generation sequencing (NGS) data";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ youhaveme9 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 386d2d8be17f..27f861d41f4c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8861,6 +8861,8 @@ self: super: with self; {
     inherit (pkgs) nftables;
   };
 
+  ngs-tools = callPackage ../development/python-modules/ngs-tools { };
+
   nh3 = callPackage ../development/python-modules/nh3 { };
 
   niaaml = callPackage ../development/python-modules/niaaml { };
