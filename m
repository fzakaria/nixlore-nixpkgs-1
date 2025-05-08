From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.auto-lazy-imports: init at 0.4.2
Date: Thu, 08 May 2025 10:17:16 +0000
Message-ID: <405188.patch.bbe729f9d55a@nixpkgs.nixlore.dev>
In-Reply-To: <405188@nixpkgs.nixlore.dev>
References: <405188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405188/commits/bbe729f9d55af82e9cf3018b47eccb70f1b89c61
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../auto-lazy-imports/default.nix             | 88 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 90 insertions(+)
 create mode 100644 pkgs/development/python-modules/auto-lazy-imports/default.nix

diff --git a/pkgs/development/python-modules/auto-lazy-imports/default.nix b/pkgs/development/python-modules/auto-lazy-imports/default.nix
new file mode 100644
index 000000000000..4ff6cf8b3fa5
--- /dev/null
+++ b/pkgs/development/python-modules/auto-lazy-imports/default.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  python,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  hatch-autorun,
+  pytestCheckHook,
+  runCommand,
+}:
+
+buildPythonPackage rec {
+  pname = "auto-lazy-imports"; # matches pypi
+  version = "0.4.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "hmiladhia";
+    repo = "lazyimports";
+    tag = "v${version}";
+    hash = "sha256-DPk/fupBuYmm7Xy5+qFkqeRoglflECuX8A0C2ncARhI=";
+  };
+
+  build-system = [
+    hatchling
+    hatch-autorun
+  ];
+
+  pythonImportsCheck = [
+    "lazyimports"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  preInstallCheck = ''
+    if [[ -f "$out/${python.sitePackages}"/hatch_autorun_auto_lazy_imports.pth ]]; then
+      echo >&2 "Found hatch_autorun_auto_lazy_imports.pth in site-packages"
+    else
+      echo >&2 "ERROR: no hatch_autorun_auto_lazy_imports.pth file found in site-packages, please re-check derivation assumptions"
+      false
+    fi
+  '';
+
+  preCheck = ''
+    # Makes python load the .pth file in site-packages
+    export NIX_PYTHONPATH="$out/${python.sitePackages}''${NIX_PYTHONPATH:+:"$NIX_PYTHONPATH"}"
+  '';
+
+  # check if NIX_PYTHONPATH is properly set in downstream environments
+  passthru.tests = {
+    check-autorun-pyenv =
+      runCommand "${pname}-check-autorun-pyenv"
+        {
+          nativeBuildInputs = [
+            (python.withPackages (ps: [
+              ps.auto-lazy-imports
+              ps.pytest
+            ]))
+          ];
+        }
+        ''
+          pytest ${src}/tests && touch $out
+        '';
+
+    # TODO: this requires user to set NIX_PYTHONPATH
+    # check-autorun-env =
+    #   runCommand "${pname}-check-autorun-env"
+    #     {
+    #       nativeBuildInputs = [
+    #         python
+    #         python.pkgs.auto-lazy-imports
+    #         python.pkgs.pytest
+    #       ];
+    #     }
+    #     ''
+    #       pytest ${src}/tests && touch $out
+    #     '';
+  };
+
+  meta = {
+    description = "Enable lazy imports using native python syntax";
+    homepage = "https://github.com/hmiladhia/lazyimports";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pbsds ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 892b5f26f0b4..e8092e9301a1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1114,6 +1114,8 @@ self: super: with self; {
 
   authres = callPackage ../development/python-modules/authres { };
 
+  auto-lazy-imports = callPackage ../development/python-modules/auto-lazy-imports { };
+
   autobahn = callPackage ../development/python-modules/autobahn { };
 
   autocommand = callPackage ../development/python-modules/autocommand { };
