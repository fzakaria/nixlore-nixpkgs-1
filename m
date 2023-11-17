From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python311Packages.imgcompare: init at 2.0.1
Date: Fri, 17 Nov 2023 03:54:14 +0000
Message-ID: <268015.patch.a830b078440b@nixpkgs.nixlore.dev>
In-Reply-To: <268015@nixpkgs.nixlore.dev>
References: <268015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268015/commits/a830b078440ba0203f319c3586c0eb501a93b219
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/imgcompare/default.nix     | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/imgcompare/default.nix

diff --git a/pkgs/development/python-modules/imgcompare/default.nix b/pkgs/development/python-modules/imgcompare/default.nix
new file mode 100644
index 000000000000..bcb98d5c3cd9
--- /dev/null
+++ b/pkgs/development/python-modules/imgcompare/default.nix
@@ -0,0 +1,49 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+
+# build-system
+, setuptools
+
+# dependencies
+, pillow
+
+# tests
+, unittestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "imgcompare";
+  version = "2.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "datenhahn";
+    repo = "imgcompare";
+    rev = version;
+    hash = "sha256-xlDtlB89CukuXeZ2Ybhy+pDwDpR4u03izlU1ltKh5+Y=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    pillow
+  ];
+
+  pythonImportsCheck = [
+    "imgcompare"
+  ];
+
+  nativeCheckInputs = [
+    unittestCheckHook
+  ];
+
+  meta = with lib; {
+    description = "Compares two images for equality or a difference percentage";
+    homepage = "https://github.com/datenhahn/imgcompare";
+    license = licenses.mit;
+    maintainers = with maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 902c583f36d5..a5f2030d2cc6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5328,6 +5328,8 @@ self: super: with self; {
 
   img2pdf = callPackage ../development/python-modules/img2pdf { };
 
+  imgcompare = callPackage ../development/python-modules/imgcompare { };
+
   imgdiff = callPackage ../development/python-modules/imgdiff { };
 
   imgsize = callPackage ../development/python-modules/imgsize { };
