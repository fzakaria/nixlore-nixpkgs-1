From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.pyiss: init at 1.0.1
Date: Sun, 06 Jul 2025 04:59:24 +0000
Message-ID: <422856.patch.da47065ca92e@nixpkgs.nixlore.dev>
In-Reply-To: <422856@nixpkgs.nixlore.dev>
References: <422856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422856/commits/da47065ca92e8008289f6d04bc7a8d9981409293
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyiss/default.nix          | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyiss/default.nix

diff --git a/pkgs/development/python-modules/pyiss/default.nix b/pkgs/development/python-modules/pyiss/default.nix
new file mode 100644
index 000000000000..b41d8c5100ec
--- /dev/null
+++ b/pkgs/development/python-modules/pyiss/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  requests,
+  voluptuous,
+  httmock,
+  unittestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "pyiss";
+  version = "1.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "HydrelioxGitHub";
+    repo = "pyiss";
+    tag = version;
+    hash = "sha256-bhxeu/06B6ba9RB9p++tRWN/Dp3KUel9DN166HryP1E=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    requests
+    voluptuous
+  ];
+
+  nativeCheckInputs = [
+    httmock
+    unittestCheckHook
+  ];
+
+  pythonImportsCheck = [ "pyiss" ];
+
+  meta = {
+    description = "Python library to access International Space Station location and data";
+    homepage = "https://github.com/HydrelioxGitHub/pyiss";
+    changelog = "https://github.com/HydrelioxGitHub/pyiss/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bdd94620cdc6..63af4dcd275d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12902,6 +12902,8 @@ self: super: with self; {
 
   pyiskra = callPackage ../development/python-modules/pyiskra { };
 
+  pyiss = callPackage ../development/python-modules/pyiss { };
+
   pyisy = callPackage ../development/python-modules/pyisy { };
 
   pyituran = callPackage ../development/python-modules/pyituran { };
