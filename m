From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] python3Packages.logassert: init at 8.2
Date: Tue, 11 Feb 2025 17:30:41 +0000
Message-ID: <381233.patch.ae37b7fef5c7@nixpkgs.nixlore.dev>
In-Reply-To: <381233@nixpkgs.nixlore.dev>
References: <381233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381233/commits/ae37b7fef5c7b0af9bd17c635d21652083e3a084
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/logassert/default.nix      | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/logassert/default.nix

diff --git a/pkgs/development/python-modules/logassert/default.nix b/pkgs/development/python-modules/logassert/default.nix
new file mode 100644
index 000000000000..04640d926e9a
--- /dev/null
+++ b/pkgs/development/python-modules/logassert/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+  flake8,
+  structlog,
+}:
+
+buildPythonPackage rec {
+  pname = "logassert";
+  version = "8.2";
+
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "facundobatista";
+    repo = "logassert";
+    tag = version;
+    hash = "sha256-wtSX1jAHanHCF58cSNluChWY3lrrsgludnnW+xVJuOo=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "logassert" ];
+
+  nativeCheckInputs = [
+    flake8
+    pytestCheckHook
+    structlog
+  ];
+
+  meta = {
+    description = "A simple Log Assertion mechanism for Python unittests";
+    homepage = "https://github.com/facundobatista/logassert";
+    changelog = "https://github.com/facundobatista/logassert/releases/tag/${version}";
+    license = lib.licenses.lgpl3Only;
+    maintainers = with lib.maintainers; [ jnsgruk ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6c8a9c3e0318..a128bbcc871e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7748,6 +7748,8 @@ self: super: with self; {
 
   log-symbols = callPackage ../development/python-modules/log-symbols { };
 
+  logassert = callPackage ../development/python-modules/logassert { };
+
   logbook = callPackage ../development/python-modules/logbook { };
 
   logfury = callPackage ../development/python-modules/logfury { };
