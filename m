From: "Edmund Miller" <git@edmundmiller.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python31{1,2}Packages.pdiff: init at 1.1.4
Date: Mon, 05 Feb 2024 14:12:10 +0000
Message-ID: <286496.patch.182598702309@nixpkgs.nixlore.dev>
In-Reply-To: <286496@nixpkgs.nixlore.dev>
References: <286496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286496/commits/1825987023097d50e742a05c75a5ab81b1ab8856
X-GitHub-Login: edmundmiller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pdiff/default.nix          | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/pdiff/default.nix

diff --git a/pkgs/development/python-modules/pdiff/default.nix b/pkgs/development/python-modules/pdiff/default.nix
new file mode 100644
index 000000000000..863cbfd40737
--- /dev/null
+++ b/pkgs/development/python-modules/pdiff/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  colorama,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "pdiff";
+  version = "1.1.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "nkouevda";
+    repo = "pdiff";
+    rev = "v${version}";
+    hash = "sha256-Ek+hWkLfbOnVQvSQ7qSLoZdhXARn5Iz/kmXlFToG2GU=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ colorama ];
+
+  pythonImportsCheck = [ "pdiff" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = {
+    description = "Pretty side-by-side diff";
+    homepage = "https://github.com/nkouevda/pdiff";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ edmundmiller ];
+    mainProgram = "pdiff";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7010d1d8a410..567d083a9a21 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9893,6 +9893,8 @@ self: super: with self; {
 
   pdfx = callPackage ../development/python-modules/pdfx { };
 
+  pdiff = callPackage ../development/python-modules/pdiff { };
+
   pdm-backend = callPackage ../development/python-modules/pdm-backend { };
 
   pdm-pep517 = callPackage ../development/python-modules/pdm-pep517 { };
