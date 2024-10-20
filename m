From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.stringzilla: init at 3.10.5
Date: Sun, 20 Oct 2024 17:30:58 +0000
Message-ID: <350066.patch.fe638e6c1320@nixpkgs.nixlore.dev>
In-Reply-To: <350066@nixpkgs.nixlore.dev>
References: <350066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350066/commits/fe638e6c1320d9b56969a8acba865b4c664e1e4b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/stringzilla/default.nix    | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/stringzilla/default.nix

diff --git a/pkgs/development/python-modules/stringzilla/default.nix b/pkgs/development/python-modules/stringzilla/default.nix
new file mode 100644
index 000000000000..7fc432e3ea19
--- /dev/null
+++ b/pkgs/development/python-modules/stringzilla/default.nix
@@ -0,0 +1,59 @@
+{
+  buildPythonPackage,
+  cargo,
+  fetchFromGitHub,
+  lib,
+  numpy,
+  pytest-repeat,
+  pytestCheckHook,
+  rustPlatform,
+  rustc,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "stringzilla";
+  version = "3.10.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ashvardanian";
+    repo = "stringzilla";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-E7w6s813OGCld/GRTHMbjVAReTGb37HlB687gP9N9FA=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoTarball {
+    inherit src;
+    name = "${pname}-${version}";
+    hash = "sha256-36LN9AoAWA//pldmQZtKMrck4EoGUW9G2vzdsRw08SA=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  nativeBuildInputs = [
+    cargo
+    rustPlatform.cargoSetupHook
+    rustc
+  ];
+
+  pythonImportsCheck = [ "stringzilla" ];
+
+  nativeCheckInputs = [
+    numpy
+    pytest-repeat
+    pytestCheckHook
+  ];
+
+  pytestFlagsArray = [ "scripts/test.py" ];
+
+  meta = {
+    changelog = "https://github.com/ashvardanian/StringZilla/releases/tag/${lib.removePrefix "refs/tags/" src.rev}";
+    description = "SIMD-accelerated string search, sort, hashes, fingerprints, & edit distances";
+    homepage = "https://github.com/ashvardanian/stringzilla";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0e4926959ab1..04bb9d80393b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15135,6 +15135,8 @@ self: super: with self; {
 
   stringparser = callPackage ../development/python-modules/stringparser { };
 
+  stringzilla = callPackage ../development/python-modules/stringzilla { };
+
   stripe = callPackage ../development/python-modules/stripe { };
 
   striprtf = callPackage ../development/python-modules/striprtf { };
