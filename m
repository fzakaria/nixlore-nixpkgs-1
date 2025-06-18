From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.sifts: init at 1.0.0
Date: Wed, 18 Jun 2025 11:18:26 +0000
Message-ID: <417806.patch.d83990f3166b@nixpkgs.nixlore.dev>
In-Reply-To: <417806@nixpkgs.nixlore.dev>
References: <417806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417806/commits/d83990f3166bfb5221b32d50d4e1f6dd271e4857
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sifts/default.nix          | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/sifts/default.nix

diff --git a/pkgs/development/python-modules/sifts/default.nix b/pkgs/development/python-modules/sifts/default.nix
new file mode 100644
index 000000000000..0d61cd7078a7
--- /dev/null
+++ b/pkgs/development/python-modules/sifts/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  setuptools,
+  setuptools-scm,
+
+  numpy,
+  psycopg2,
+  sqlalchemy,
+
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "sifts";
+  version = "1.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "DavidMStraub";
+    repo = "sifts";
+    rev = "v${version}";
+    hash = "sha256-n1lPV9EqibrYjwC7IOQ8lYcNLLfQLmMvZteIJ2fcKVs=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    numpy
+    psycopg2
+    sqlalchemy
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  disabledTestPaths = [
+    "tests/sifts/test_postgres.py" # requires pytest-docker
+  ];
+
+  pythonImportsCheck = [
+    "sifts"
+  ];
+
+  meta = {
+    description = "Simple full-text & vector search library with SQL backend";
+    homepage = "https://github.com/DavidMStraub/sifts";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ tomasajt ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4500424ff494..af8bc3878d0d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16416,6 +16416,8 @@ self: super: with self; {
 
   sievelib = callPackage ../development/python-modules/sievelib { };
 
+  sifts = callPackage ../development/python-modules/sifts { };
+
   signalslot = callPackage ../development/python-modules/signalslot { };
 
   signedjson = callPackage ../development/python-modules/signedjson { };
