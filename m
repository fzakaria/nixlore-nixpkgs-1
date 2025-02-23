From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.coolname: init at 2.2.0
Date: Sun, 23 Feb 2025 10:54:51 +0000
Message-ID: <384484.patch.68d38bed114a@nixpkgs.nixlore.dev>
In-Reply-To: <384484@nixpkgs.nixlore.dev>
References: <384484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384484/commits/68d38bed114aef77c5225292ca1c7fc614ad2804
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

coolname: use tag
---
 .../python-modules/coolname/default.nix       | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/coolname/default.nix

diff --git a/pkgs/development/python-modules/coolname/default.nix b/pkgs/development/python-modules/coolname/default.nix
new file mode 100644
index 000000000000..d83bc41ff415
--- /dev/null
+++ b/pkgs/development/python-modules/coolname/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "coolname";
+  version = "2.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "alexanderlukanin13";
+    repo = "coolname";
+    tag = version;
+    hash = "sha256-6po9SJGVvOEoSSBtRsbbFE59APFrSkF7uQqaJA8ejoU=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  pythonImportsCheck = [
+    "coolname"
+  ];
+
+  # Tests require coolname.data to be packaged
+  doCheck = false;
+
+  meta = {
+    description = "Random Name and Slug Generator";
+    homepage = "https://github.com/alexanderlukanin13/coolname";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ happysalada ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fa6c77666d55..c7bea2c22951 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2682,6 +2682,8 @@ self: super: with self; {
 
   cookies = callPackage ../development/python-modules/cookies { };
 
+  coolname = callPackage ../development/python-modules/coolname { };
+
   coordinates = callPackage ../development/python-modules/coordinates { };
 
   copykitten = callPackage ../development/python-modules/copykitten { };
