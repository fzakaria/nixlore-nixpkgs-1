From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/49] python312Packages.lcn-frontend: init at 0.1.6
Date: Sun, 01 Sep 2024 02:37:02 +0000
Message-ID: <338722.patch.28ef7195fbac@nixpkgs.nixlore.dev>
In-Reply-To: <338722@nixpkgs.nixlore.dev>
References: <338722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338722/commits/28ef7195fbaca6b3c96e0e9ef8fbb334c9c44cbf
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lcn-frontend/default.nix   | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/lcn-frontend/default.nix

diff --git a/pkgs/development/python-modules/lcn-frontend/default.nix b/pkgs/development/python-modules/lcn-frontend/default.nix
new file mode 100644
index 000000000000..2ddb12711b41
--- /dev/null
+++ b/pkgs/development/python-modules/lcn-frontend/default.nix
@@ -0,0 +1,39 @@
+{
+  buildPythonPackage,
+  fetchPypi,
+  lib,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "lcn-frontend";
+  version = "0.1.6";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "lcn_frontend";
+    inherit version;
+    hash = "sha256-bOR2BFYHZjRVhlH72ljqp4WKtWdqBkzZNyrmtuIzmIM=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools~=68.0" setuptools \
+      --replace-fail "wheel~=0.40.0" wheel
+  '';
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "lcn_frontend" ];
+
+  # upstream has no tests
+  doCheck = false;
+
+  meta = {
+    changelog = "https://github.com/alengwenus/lcn-frontend/releases/tag/${version}";
+    description = "LCN panel for Home Assistant";
+    homepage = "https://github.com/alengwenus/lcn-frontend";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b24c47a3fc91..9129ef1b2a05 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6875,6 +6875,8 @@ self: super: with self; {
 
   lcgit = callPackage ../development/python-modules/lcgit { };
 
+  lcn-frontend = callPackage ../development/python-modules/lcn-frontend { };
+
   lcov-cobertura = callPackage ../development/python-modules/lcov-cobertura { };
 
   ld2410-ble = callPackage ../development/python-modules/ld2410-ble { };
