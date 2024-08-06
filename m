From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.stookwijzer: init at 1.4.9
Date: Tue, 06 Aug 2024 10:07:18 +0000
Message-ID: <332681.patch.f7985fd50679@nixpkgs.nixlore.dev>
In-Reply-To: <332681@nixpkgs.nixlore.dev>
References: <332681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332681/commits/f7985fd506795cbf553c9b71d3ac65ee2cec3d11
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/stookwijzer/default.nix    | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/stookwijzer/default.nix

diff --git a/pkgs/development/python-modules/stookwijzer/default.nix b/pkgs/development/python-modules/stookwijzer/default.nix
new file mode 100644
index 000000000000..e7ca1728ee10
--- /dev/null
+++ b/pkgs/development/python-modules/stookwijzer/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  aiohttp,
+  pytz,
+}:
+
+buildPythonPackage rec {
+  pname = "stookwijzer";
+  version = "1.4.9";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "fwestenberg";
+    repo = "stookwijzer";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-QXCusmbt40Tg73ozl9nIDgMtQJ152uNhOuFyHn+OEA8=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    pytz
+  ];
+
+  pythonImportsCheck = [ "stookwijzer" ];
+
+  # upstream has no tests
+  doCheck = false;
+
+  meta = {
+    changelog = "https://github.com/fwestenberg/stookwijzer/releases/tag/v${version}";
+    description = "Python package for the Stookwijzer API";
+    homepage = "https://github.com/fwestenberg/stookwijzer";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 686ad65a8bc0..bfdfa4b49f77 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14984,6 +14984,8 @@ self: super: with self; {
 
   stookalert = callPackage ../development/python-modules/stookalert { };
 
+  stookwijzer = callPackage ../development/python-modules/stookwijzer { };
+
   stopit = callPackage ../development/python-modules/stopit { };
 
   stransi = callPackage ../development/python-modules/stransi { };
