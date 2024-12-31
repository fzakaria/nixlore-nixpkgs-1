From: "Otto Sabart" <seberm@seberm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pyhik: init at 0.3.2
Date: Tue, 31 Dec 2024 14:37:02 +0000
Message-ID: <369691.patch.85f5ec38cf8b@nixpkgs.nixlore.dev>
In-Reply-To: <369691@nixpkgs.nixlore.dev>
References: <369691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369691/commits/85f5ec38cf8b1010b9575470f75af8d16f1f78cc
X-GitHub-Login: seberm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyhik/default.nix          | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyhik/default.nix

diff --git a/pkgs/development/python-modules/pyhik/default.nix b/pkgs/development/python-modules/pyhik/default.nix
new file mode 100644
index 000000000000..dcd03367d11e
--- /dev/null
+++ b/pkgs/development/python-modules/pyhik/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pydispatcher,
+  requests,
+}:
+
+buildPythonPackage rec {
+  pname = "pyhik";
+  version = "0.3.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mezz64";
+    repo = "pyHik";
+    tag = version;
+    hash = "sha256-GqBHmwzQsnVGK1M2kKV3lQ3s7tsudoxmLC7xxGH55E0=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    pydispatcher
+    requests
+  ];
+
+  meta = with lib; {
+    changelog = "https://github.com/mezz64/pyHik/releases/tag/${src.tag}";
+    homepage = "https://github.com/mezz64/pyhik";
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ seberm ];
+    license = licenses.mit;
+    description = "Python module aiming to expose common API events from a Hikvision IP camera or NVR.";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1056a924484e..2ce8e35876c6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10547,6 +10547,8 @@ self: super: with self; {
 
   pyhepmc = callPackage ../development/python-modules/pyhepmc { };
 
+  pyhik = callPackage ../development/python-modules/pyhik { };
+
   pyhiveapi = callPackage ../development/python-modules/pyhiveapi { };
 
   pyhumps = callPackage ../development/python-modules/pyhumps { };
