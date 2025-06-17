From: "Johan Herland" <johan@herland.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pan-python: init at 0.25.0
Date: Tue, 17 Jun 2025 14:55:06 +0000
Message-ID: <417566.patch.68cf4d4fec0c@nixpkgs.nixlore.dev>
In-Reply-To: <417566@nixpkgs.nixlore.dev>
References: <417566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417566/commits/68cf4d4fec0c041e3cbc7ff82e3582f5afb833ae
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pan-python/default.nix     | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/pan-python/default.nix

diff --git a/pkgs/development/python-modules/pan-python/default.nix b/pkgs/development/python-modules/pan-python/default.nix
new file mode 100644
index 000000000000..d1d13a1401ca
--- /dev/null
+++ b/pkgs/development/python-modules/pan-python/default.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchurl,
+}:
+
+buildPythonPackage rec {
+  pname = "pan-python";
+  version = "0.25.0";
+  format = "wheel";
+
+  # fetchPypi doesn't appear to work, possibly because the uploaded archives on PyPI
+  # are named (notice '_' vs. '-'):
+  #  - pan-python-0.25.0.tar.gz
+  #  - pan_python-0.25.0-py3-none-any.whl
+  src = fetchurl {
+    url = "https://files.pythonhosted.org/packages/68/b0/0af75e586869bc5eee67e75472771e820189cbedbdde619353191a2828b7/pan_python-0.25.0-py3-none-any.whl";
+    hash = "sha256-IWqXsFORXzo8n+J39ZaqAK1vD1uIxy3idtt1+Sq5x+0=";
+  };
+
+  pythonImportsCheck = [ "pan" ];
+
+  meta = {
+    description = "Python package for Palo Alto Networks Next-Generation Firewalls, WildFire and AutoFocus";
+    homepage = "https://github.com/kevinsteves/pan-python";
+    changelog = "https://github.com/kevinsteves/pan-python/releases/tag/v${version}";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ jherland ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e722cfc7ae0c..b6b8fdc0ed87 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11260,6 +11260,8 @@ self: super: with self; {
 
   pamqp = callPackage ../development/python-modules/pamqp { };
 
+  pan-python = callPackage ../development/python-modules/pan-python { };
+
   panacotta = callPackage ../development/python-modules/panacotta { };
 
   panasonic-viera = callPackage ../development/python-modules/panasonic-viera { };
