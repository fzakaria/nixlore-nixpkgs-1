From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pykickstart: init at 3.62
Date: Thu, 13 Feb 2025 05:36:18 +0000
Message-ID: <381653.patch.893c19197383@nixpkgs.nixlore.dev>
In-Reply-To: <381653@nixpkgs.nixlore.dev>
References: <381653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381653/commits/893c191973837db2bc02a924c3907eae29fe2e8d
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pykickstart/package.nix | 46 +++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/py/pykickstart/package.nix

diff --git a/pkgs/by-name/py/pykickstart/package.nix b/pkgs/by-name/py/pykickstart/package.nix
new file mode 100644
index 000000000000..884cf64ce659
--- /dev/null
+++ b/pkgs/by-name/py/pykickstart/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  gettext,
+  gitMinimal,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "pykickstart";
+  version = "3.62";
+
+  src = fetchFromGitHub {
+    owner = "pykickstart";
+    repo = "pykickstart";
+    tag = "r${version}";
+    hash = "sha256-QoMIr1nDGOMzAJ7pO2SdsZIcrSPFt/YEXJz201cXZQo=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    requests
+  ];
+
+  nativeBuildInputs = [
+    gettext
+    gitMinimal
+  ];
+
+  # All checks are for RedHat's weird translation library.
+  # Can't package it and not really necessary so disable them.
+  doCheck = false;
+
+  meta = {
+    description = "Python package to interact with Kickstart files commonly found in the RPM world";
+    homepage = "https://github.com/pykickstart/pykickstart";
+    changelog = "https://github.com/pykickstart/pykickstart/releases/tag/r${version}";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [
+      thefossguy
+    ];
+  };
+}
