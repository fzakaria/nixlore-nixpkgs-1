From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] python312Packages.maseya-z3pr: init at 1.0.0.rc1
Date: Wed, 13 Nov 2024 00:59:53 +0000
Message-ID: <355563.patch.d7f6c92654e7@nixpkgs.nixlore.dev>
In-Reply-To: <355563@nixpkgs.nixlore.dev>
References: <355563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355563/commits/d7f6c92654e7af7c5b8425ee0f2fff76b4b747e7
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/maseya-z3pr/default.nix    | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/maseya-z3pr/default.nix

diff --git a/pkgs/development/python-modules/maseya-z3pr/default.nix b/pkgs/development/python-modules/maseya-z3pr/default.nix
new file mode 100644
index 000000000000..822be6e8d76c
--- /dev/null
+++ b/pkgs/development/python-modules/maseya-z3pr/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+  nix-update-script,
+}:
+buildPythonPackage rec {
+  pname = "maseya-z3pr";
+  version = "1.0.0.rc1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Maseya";
+    repo = "z3pr-py";
+    rev = "v${version}";
+    hash = "sha256-T/UN/AkVbvIDBynzUcwPzKB/PfvfI3IrGWxppFcfjD4=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pytestFlagsArray = [ "tests/*_test.py" ];
+
+  pythonImportsCheck = [ "maseya.z3pr" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Zelda 3 Palette Randomizer";
+    homepage = "https://github.com/Maseya/z3pr-py";
+    changelog = "https://github.com/Maseya/z3pr-py/blob/master/CHANGELOG.md";
+    license = lib.licenses.lgpl3Only;
+    maintainers = with lib.maintainers; [ pyrox0 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5ac7185637a9..6e89690974aa 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7798,6 +7798,8 @@ self: super: with self; {
 
   marshmallow-sqlalchemy = callPackage ../development/python-modules/marshmallow-sqlalchemy { };
 
+  maseya-z3pr = callPackage ../development/python-modules/maseya-z3pr { };
+
   mashumaro = callPackage ../development/python-modules/mashumaro { };
 
   masky = callPackage ../development/python-modules/masky { };
