From: "Johannes Fleck" <jfleck@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.pyfulgur: init at 0.41.0
Date: Wed, 07 May 2025 19:22:41 +0000
Message-ID: <405028.patch.e1bba5053e59@nixpkgs.nixlore.dev>
In-Reply-To: <405028@nixpkgs.nixlore.dev>
References: <405028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405028/commits/e1bba5053e5943d77cac37d45c911133356883d0
X-GitHub-Login: Bohreromir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../python-modules/pyfulgur/default.nix       | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyfulgur/default.nix

diff --git a/pkgs/development/python-modules/pyfulgur/default.nix b/pkgs/development/python-modules/pyfulgur/default.nix
new file mode 100644
index 000000000000..e7d33fb6440d
--- /dev/null
+++ b/pkgs/development/python-modules/pyfulgur/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  cargo,
+  rustc,
+  rustPlatform,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pyfulgur";
+  version = "0.41.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "fulgur-rs";
+    repo = "fulgur";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-984DZa9rlrmw2lnQcD0pFtilObiHqAYEMAnvf1dV6eI=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-8TDiqAkN/+AWABTJLPHaivN7IOprQXqe8xICC6RTavE=";
+  };
+
+  buildAndTestSubdir = "crates/pyfulgur";
+
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+    cargo
+    rustc
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  enabledTestPaths = [ "crates/pyfulgur/tests" ];
+
+  pythonImportsCheck = [ "pyfulgur" ];
+
+  meta = {
+    description = "Python bindings for fulgur, an offline HTML/CSS to PDF converter";
+    homepage = "https://github.com/fulgur-rs/fulgur";
+    changelog = "https://github.com/fulgur-rs/fulgur/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ bohreromir ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 91d5385cf3e0..cf612cd905a8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15346,6 +15346,8 @@ self: super: with self; {
 
   pyfttt = callPackage ../development/python-modules/pyfttt { };
 
+  pyfulgur = callPackage ../development/python-modules/pyfulgur { };
+
   pyfume = callPackage ../development/python-modules/pyfume { };
 
   pyfunctional = callPackage ../development/python-modules/pyfunctional { };
