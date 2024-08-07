From: "Cabia Rangris" <cab@cab.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.senf: init at 1.5.0
Date: Wed, 07 Aug 2024 21:06:06 +0000
Message-ID: <333086.patch.851c274158c0@nixpkgs.nixlore.dev>
In-Reply-To: <333086@nixpkgs.nixlore.dev>
References: <333086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333086/commits/851c274158c0c88a221ea107243404c2e698d7be
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: OTABI Tomoya <tomoya.otabi@gmail.com>
---
 .../python-modules/senf/default.nix           | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/senf/default.nix

diff --git a/pkgs/development/python-modules/senf/default.nix b/pkgs/development/python-modules/senf/default.nix
new file mode 100644
index 000000000000..14ed23d06933
--- /dev/null
+++ b/pkgs/development/python-modules/senf/default.nix
@@ -0,0 +1,37 @@
+{
+  buildPythonPackage,
+  fetchPypi,
+  lib,
+  hypothesis,
+  pytestCheckHook,
+}:
+buildPythonPackage rec {
+  pname = "senf";
+  version = "1.5.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-kFlFEOqYVBM47YWmwUOPuiCqoqSW+I3y0tNlSFZjjNE=";
+  };
+
+  nativeCheckInputs = [
+    hypothesis
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # Both don't work even with HOME specified...
+    "test_getuserdir"
+    "test_expanduser_user"
+  ];
+
+  pythonImportsCheck = [ "senf" ];
+
+  meta = with lib; {
+    description = "Consistent filename handling for all Python versions and platforms";
+    homepage = "https://senf.readthedocs.io/en/latest/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ cab404 ];
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 814d2b1bf33d..477a2b479fc8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14167,6 +14167,8 @@ self: super: with self; {
 
   sendgrid = callPackage ../development/python-modules/sendgrid { };
 
+  senf = callPackage ../development/python-modules/senf { };
+
   sense-energy = callPackage ../development/python-modules/sense-energy { };
 
   sensirion-ble = callPackage ../development/python-modules/sensirion-ble { };
