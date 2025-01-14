From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pipenv-poetry-migrate: move from python3Packages
Date: Tue, 14 Jan 2025 09:38:40 +0000
Message-ID: <373681.patch.e55003d29d70@nixpkgs.nixlore.dev>
In-Reply-To: <373681@nixpkgs.nixlore.dev>
References: <373681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373681/commits/e55003d29d70e696ed6a266d05e7effd47887499
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pi/pipenv-poetry-migrate/package.nix      | 37 +++++++++++++++
 .../pipenv-poetry-migrate/default.nix         | 45 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 4 files changed, 38 insertions(+), 47 deletions(-)
 create mode 100644 pkgs/by-name/pi/pipenv-poetry-migrate/package.nix
 delete mode 100644 pkgs/development/python-modules/pipenv-poetry-migrate/default.nix

diff --git a/pkgs/by-name/pi/pipenv-poetry-migrate/package.nix b/pkgs/by-name/pi/pipenv-poetry-migrate/package.nix
new file mode 100644
index 000000000000..935d1d276e25
--- /dev/null
+++ b/pkgs/by-name/pi/pipenv-poetry-migrate/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "pipenv-poetry-migrate";
+  version = "0.6.0";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "yhino";
+    repo = "pipenv-poetry-migrate";
+    tag = "v${version}";
+    hash = "sha256-M31bOvKGUlkzfZRQAxTkxhX8m9cCzEvsNZdyIyipwGI=";
+  };
+
+  nativeBuildInputs = [ python3Packages.poetry-core ];
+
+  propagatedBuildInputs = with python3Packages; [
+    setuptools # for pkg_resources
+    tomlkit
+    typer
+  ];
+
+  nativeCheckInputs = [ python3Packages.pytestCheckHook ];
+
+  meta = with lib; {
+    description = "This is simple migration script, migrate pipenv to poetry";
+    mainProgram = "pipenv-poetry-migrate";
+    homepage = "https://github.com/yhino/pipenv-poetry-migrate";
+    changelog = "https://github.com/yhino/pipenv-poetry-migrate/blob/v${version}/CHANGELOG.md";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ gador ];
+  };
+}
diff --git a/pkgs/development/python-modules/pipenv-poetry-migrate/default.nix b/pkgs/development/python-modules/pipenv-poetry-migrate/default.nix
deleted file mode 100644
index 3a18abb09845..000000000000
--- a/pkgs/development/python-modules/pipenv-poetry-migrate/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  pytestCheckHook,
-  pythonOlder,
-  poetry-core,
-  tomlkit,
-  typer,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "pipenv-poetry-migrate";
-  version = "0.6.0";
-  format = "pyproject";
-
-  disabled = pythonOlder "3.8";
-
-  src = fetchFromGitHub {
-    owner = "yhino";
-    repo = "pipenv-poetry-migrate";
-    tag = "v${version}";
-    hash = "sha256-M31bOvKGUlkzfZRQAxTkxhX8m9cCzEvsNZdyIyipwGI=";
-  };
-
-  nativeBuildInputs = [ poetry-core ];
-
-  propagatedBuildInputs = [
-    setuptools # for pkg_resources
-    tomlkit
-    typer
-  ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  meta = with lib; {
-    description = "This is simple migration script, migrate pipenv to poetry";
-    mainProgram = "pipenv-poetry-migrate";
-    homepage = "https://github.com/yhino/pipenv-poetry-migrate";
-    changelog = "https://github.com/yhino/pipenv-poetry-migrate/blob/v${version}/CHANGELOG.md";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ gador ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 63ce8623c688..ae38137c3be3 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -432,6 +432,7 @@ mapAliases ({
   pdfx = throw "pdfx has been removed because the upstream repository was archived in 2023"; # Added 2024-10-04
   pep257 = pydocstyle; # added 2022-04-12
   pillow-simd = throw "pillow-simd has been removed for lagging behind pillow upstream, which exposes it to various security issues."; # Added 2024-10-24
+  pipenv-poetry-migrate = throw "pipenv-poetry-migrate was promoted to a top-level attribute"; # added 2025-01-14
   pixelmatch = "pixelmatch has been removed as it was unmaintained"; # Added 2024-08-18
   pkutils = throw "pkutils was removed as it was unused and is not applicable to modern Python build tools"; # added 2024-07-28
   poetry = throw "poetry was promoted to a top-level attribute, use poetry-core to build Python packages"; # added 2023-01-09
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 96b12495057e..aee3d5dc1241 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10413,8 +10413,6 @@ self: super: with self; {
 
   pipe = callPackage ../development/python-modules/pipe { };
 
-  pipenv-poetry-migrate = callPackage ../development/python-modules/pipenv-poetry-migrate { };
-
   piper-phonemize = callPackage ../development/python-modules/piper-phonemize {
     onnxruntime-native = pkgs.onnxruntime;
     piper-phonemize-native = pkgs.piper-phonemize;
