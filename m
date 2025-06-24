From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.wassima: init at 2.0.1
Date: Tue, 24 Jun 2025 15:36:28 +0000
Message-ID: <419602.patch.f23570097926@nixpkgs.nixlore.dev>
In-Reply-To: <419602@nixpkgs.nixlore.dev>
References: <419602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419602/commits/f2357009792624063213e836faa7cb7d66a60146
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/wassima/default.nix        | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/wassima/default.nix

diff --git a/pkgs/development/python-modules/wassima/default.nix b/pkgs/development/python-modules/wassima/default.nix
new file mode 100644
index 000000000000..813c6c3de917
--- /dev/null
+++ b/pkgs/development/python-modules/wassima/default.nix
@@ -0,0 +1,39 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  lib,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "wassima";
+  version = "2.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jawah";
+    repo = "wassima";
+    tag = version;
+    hash = "sha256-MUGB8x4+G+B4cknCeiCcTqKwa8Gea8QrRyM4sYbVxdA=";
+  };
+
+  build-system = [ hatchling ];
+
+  pythonImportsCheck = [ "wassima" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  # tests connect to the internet
+  doCheck = false;
+
+  meta = {
+    changelog = "https://github.com/jawah/wassima/blob/${src.tag}/CHANGELOG.md";
+    description = "Access your OS root certificates with utmost ease";
+    homepage = "https://github.com/jawah/wassima";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3550018206e0..120c1273cf3d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19687,6 +19687,8 @@ self: super: with self; {
 
   wasserstein = callPackage ../development/python-modules/wasserstein { };
 
+  wassima = callPackage ../development/python-modules/wassima { };
+
   wat = callPackage ../development/python-modules/wat { };
 
   watchdog = callPackage ../development/python-modules/watchdog { };
