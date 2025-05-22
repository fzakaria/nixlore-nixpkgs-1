From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.pip-install-test: init at 0.5
Date: Thu, 22 May 2025 02:59:26 +0000
Message-ID: <409626.patch.f19482996468@nixpkgs.nixlore.dev>
In-Reply-To: <409626@nixpkgs.nixlore.dev>
References: <409626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409626/commits/f194829964688221378472a48c7897c714dae1be
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pip-install-test/default.nix              | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 pkgs/development/python-modules/pip-install-test/default.nix

diff --git a/pkgs/development/python-modules/pip-install-test/default.nix b/pkgs/development/python-modules/pip-install-test/default.nix
new file mode 100644
index 000000000000..81b596ac3fe9
--- /dev/null
+++ b/pkgs/development/python-modules/pip-install-test/default.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+}:
+
+buildPythonPackage rec {
+  pname = "pip-install-test";
+  version = "0.5";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-wzxGztmGW1mWPoblSQGUdSC9tzv5GEnN27AAdCWYu2c=";
+  };
+
+  pythonImportsCheck = [ "pip_install_test" ];
+
+  meta = {
+    description = "Minimal stub package to test success of pip install";
+    homepage = "https://pypi.org/project/pip-install-test";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ emaryn ];
+  };
+}
