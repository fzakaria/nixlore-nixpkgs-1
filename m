From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/34] python312Packages.pyiskra: init at 0.1.14
Date: Thu, 03 Oct 2024 02:49:46 +0000
Message-ID: <346048.patch.f645888bb560@nixpkgs.nixlore.dev>
In-Reply-To: <346048@nixpkgs.nixlore.dev>
References: <346048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346048/commits/f645888bb56091ec2a3946079ee2c0364e86f716
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyiskra/default.nix        | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyiskra/default.nix

diff --git a/pkgs/development/python-modules/pyiskra/default.nix b/pkgs/development/python-modules/pyiskra/default.nix
new file mode 100644
index 000000000000..844299d01bc6
--- /dev/null
+++ b/pkgs/development/python-modules/pyiskra/default.nix
@@ -0,0 +1,41 @@
+{
+  aiohttp,
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  pymodbus,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "pyiskra";
+  version = "0.1.14";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Iskramis";
+    repo = "pyiskra";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-OLNUa11UULiW6E8nVy5rUyN7iAD7KdM+R76m2zaDOgc=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    pymodbus
+  ];
+
+  pythonImportsCheck = [ "pyiskra" ];
+
+  # upstream has no tests
+  doCheck = false;
+
+  meta = {
+    changelog = "https://github.com/Iskramis/pyiskra/releases/tag/v${version}";
+    description = "Python Iskra devices interface";
+    homepage = "https://github.com/Iskramis/pyiskra";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8f4eea5319ab..b5a9648c6a34 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10200,6 +10200,8 @@ self: super: with self; {
 
   pyisemail = callPackage ../development/python-modules/pyisemail { };
 
+  pyiskra = callPackage ../development/python-modules/pyiskra { };
+
   pyisy = callPackage ../development/python-modules/pyisy { };
 
   pyixapi = callPackage ../development/python-modules/pyixapi { };
