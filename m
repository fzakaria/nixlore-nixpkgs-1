From: =?utf-8?q?Lennart_M=C3=BChlenmeier?= <lennart@cope.cool>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.haralyzer: init at 2.4.1
Date: Sat, 07 Sep 2024 14:37:52 +0000
Message-ID: <340315.patch.99e301e0d41d@nixpkgs.nixlore.dev>
In-Reply-To: <340315@nixpkgs.nixlore.dev>
References: <340315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340315/commits/99e301e0d41d626ff01992e1206982a2b81bfb7c
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/haralyzer/default.nix      | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/haralyzer/default.nix

diff --git a/pkgs/development/python-modules/haralyzer/default.nix b/pkgs/development/python-modules/haralyzer/default.nix
new file mode 100644
index 000000000000..3d9ba6660861
--- /dev/null
+++ b/pkgs/development/python-modules/haralyzer/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  python-dateutil,
+}:
+
+buildPythonPackage rec {
+  pname = "haralyzer";
+  version = "2.4.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "haralyzer";
+    repo = "haralyzer";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-4Q0kNorZwE1zvh768sLRgIP4vRvI1Ide3uSfzqL5oIU=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    python-dateutil
+  ];
+
+  meta = {
+    changelog = "https://github.com/haralyzer/haralyzer/releases/tag/${version}";
+    description = "A Framework For Using HAR Files To Analyze Web Pages";
+    homepage = "https://github.com/haralyzer/haralyzer";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ riotbib ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a1567654feaf..6feaa4afb2c6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5523,6 +5523,8 @@ self: super: with self; {
 
   hap-python = callPackage ../development/python-modules/hap-python { };
 
+  haralyzer = callPackage ../development/python-modules/haralyzer { };
+
   hass-client = callPackage ../development/python-modules/hass-client { };
 
   hass-nabucasa = callPackage ../development/python-modules/hass-nabucasa { };
