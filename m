From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.cykhash: init at 2.0.1
Date: Sun, 25 Aug 2024 16:05:21 +0000
Message-ID: <337281.patch.98e41cd43003@nixpkgs.nixlore.dev>
In-Reply-To: <337281@nixpkgs.nixlore.dev>
References: <337281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337281/commits/98e41cd43003c9d0a99f3143adafb74137a16d70
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cykhash/default.nix        | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/cykhash/default.nix

diff --git a/pkgs/development/python-modules/cykhash/default.nix b/pkgs/development/python-modules/cykhash/default.nix
new file mode 100644
index 000000000000..779835549c00
--- /dev/null
+++ b/pkgs/development/python-modules/cykhash/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonAtLeast,
+  cython,
+  setuptools,
+  numpy,
+
+  distutils,
+  pytestCheckHook,
+}:
+
+buildPythonPackage {
+  pname = "cykhash";
+  version = "2.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "realead";
+    repo = "cykhash";
+    rev = "fdecec42188eb8610e17b9920852eeedb3948aaf";
+    hash = "sha256-71a8GuaoIMxC7VMnWWoowmo+WLZIzULQzXUm7tHL2II=";
+  };
+
+  build-system = [
+    cython
+    setuptools
+  ];
+
+  pythonImportsCheck = [ "cykhash" ];
+
+  preCheck = ''
+    cd tests/unit_tests
+    export HOME=$TMPDIR
+  '';
+
+  nativeCheckInputs =
+    [
+      pytestCheckHook
+      numpy
+    ]
+    ++ lib.optionals (pythonAtLeast "3.12") [
+      # distutils tests do not work on darwin
+      (distutils.overridePythonAttrs { doCheck = !stdenv.hostPlatform.isDarwin; })
+    ];
+
+  meta = {
+    description = "Cython wrapper for khash";
+    homepage = "https://github.com/realead/cykhash";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ natsukium ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index eac120668263..846d241ef48e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2759,6 +2759,8 @@ self: super: with self; {
 
   cyclopts = callPackage ../development/python-modules/cyclopts { };
 
+  cykhash = callPackage ../development/python-modules/cykhash { };
+
   cymem = callPackage ../development/python-modules/cymem { };
 
   cypari2 = callPackage ../development/python-modules/cypari2 { };
