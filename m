From: "Allison Bentley" <allison@bentley.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/19] python3Packages.pylops: init at 2.4.0
Date: Fri, 30 May 2025 21:30:21 +0000
Message-ID: <412482.patch.967eaf5bac18@nixpkgs.nixlore.dev>
In-Reply-To: <412482@nixpkgs.nixlore.dev>
References: <412482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412482/commits/967eaf5bac182990f332a1dfc8efbb7dcfecf41c
X-GitHub-Login: hcenge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pylops/default.nix         | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/pylops/default.nix

diff --git a/pkgs/development/python-modules/pylops/default.nix b/pkgs/development/python-modules/pylops/default.nix
new file mode 100644
index 000000000000..42ef95c897bf
--- /dev/null
+++ b/pkgs/development/python-modules/pylops/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  setuptools,
+  setuptools-scm,
+
+  numpy,
+  scipy,
+}:
+
+buildPythonPackage rec {
+  pname = "pylops";
+  version = "2.4.0";
+
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = pname;
+    repo = pname;
+    rev = "V${version}";
+    hash = "sha256-8ocZM+4GipqK2BJQJFJgbY7YLLQu6G3LkiZ1HFm1Dl4=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    numpy
+    scipy
+  ];
+
+  pythonImportsCheck = [ "pylops" ];
+
+  meta = with lib; {
+    description = "Open-source Python library focused on providing a backend-agnostic, idiomatic, matrix-free library of linear operators and related computations";
+    homepage = "https://pylops.readthedocs.io/en/stable/index.html";
+    license = licenses.lgpl3Only;
+    maintainers = with maintainers; [
+      classic-ally
+      hcenge
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bb6eba70be24..e4b2f9d319bc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12792,6 +12792,8 @@ self: super: with self; {
 
   pyloggermanager = callPackage ../development/python-modules/pyloggermanager { };
 
+  pylops = callPackage ../development/python-modules/pylops { };
+
   pylpsd = callPackage ../development/python-modules/pylpsd { };
 
   pylru = callPackage ../development/python-modules/pylru { };
