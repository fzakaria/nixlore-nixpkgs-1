From: "qxrein" <manavrj.07@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python-modules/fastcov: Init at v1.16
Date: Sun, 06 Jul 2025 22:50:50 +0000
Message-ID: <423044.patch.05623acb5d47@nixpkgs.nixlore.dev>
In-Reply-To: <423044@nixpkgs.nixlore.dev>
References: <423044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423044/commits/05623acb5d47c46efee20c1d5582bb298e9979c2
X-GitHub-Login: qxrein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python-modules/fastcov: formatting fixes

python-modules/fastconv: suggested fixes
---
 .../python-modules/fastcov/default.nix        | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/fastcov/default.nix

diff --git a/pkgs/development/python-modules/fastcov/default.nix b/pkgs/development/python-modules/fastcov/default.nix
new file mode 100644
index 000000000000..ffa87216a6a1
--- /dev/null
+++ b/pkgs/development/python-modules/fastcov/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "fastcov";
+  version = "1.16";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "RPGillespie6";
+    repo = "fastcov";
+    tag = "v${version}";
+    hash = "sha256-frpX0b8jqKfsxQrts5XkOkjgKlmi7p1r/+Mu7Dl4mm8=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "fastcov" ];
+
+  postInstall = ''
+    install -Dm755 utils/fastcov_summary.py $out/bin/fastcov_summary
+    install -Dm755 utils/fastcov_to_sonarqube.py $out/bin/fastcov_to_sonarqube
+  '';
+
+  meta = {
+    description = "A parallelized gcov wrapper for generating intermediate coverage formats fast";
+    longDescription = ''
+      The goal of fastcov is to generate code coverage intermediate formats as fast as possible,
+      even for large projects with hundreds of gcda objects. The intermediate formats may then
+      be consumed by a report generator such as lcov's genhtml, or a dedicated front end such
+      as coveralls, codecov, etc. fastcov was originally designed to be a drop-in replacement
+      for lcov (application coverage only, not kernel coverage).
+    '';
+    homepage = "https://github.com/RPGillespie6/fastcov";
+    changelog = "https://github.com/RPGillespie6/fastcov/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.qxrein ];
+    mainProgram = "fastcov";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a4e739e70e5b..af843d47f8ea 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4928,6 +4928,8 @@ self: super: with self; {
 
   fastcore = callPackage ../development/python-modules/fastcore { };
 
+  fastcov = callPackage ../development/python-modules/fastcov { };
+
   fastcrc = callPackage ../development/python-modules/fastcrc { };
 
   fastdiff = callPackage ../development/python-modules/fastdiff { };
