From: "Julian Lobbes" <julian@lobbes.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hyprpy: init at 0.2.0
Date: Fri, 03 Jan 2025 11:14:36 +0000
Message-ID: <370560.patch.2b72dcdd1268@nixpkgs.nixlore.dev>
In-Reply-To: <370560@nixpkgs.nixlore.dev>
References: <370560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370560/commits/2b72dcdd1268f0e93498f628ee8d95fce96775fd
X-GitHub-Login: ulinja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hyprpy/default.nix         | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/hyprpy/default.nix

diff --git a/pkgs/development/python-modules/hyprpy/default.nix b/pkgs/development/python-modules/hyprpy/default.nix
new file mode 100644
index 000000000000..20c0a8bb8274
--- /dev/null
+++ b/pkgs/development/python-modules/hyprpy/default.nix
@@ -0,0 +1,42 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  pydantic,
+  pythonOlder,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "hyprpy";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "ulinja";
+    repo = "hyprpy";
+    tag = "v${version}";
+    hash = "sha256-b312PmJoVPT5Dt695JdTgDCVlm2LcD0hMmsRUqs3VcQ=";
+  };
+
+  pyproject = true;
+  disabled = pythonOlder "3.7";
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    pydantic
+  ];
+
+  doCheck = false;
+  pythonImportsCheck = [ "hyprpy" ];
+
+  meta = with lib; {
+    description = "Python bindings for Hyprland";
+    homepage = "https://github.com/ulinja/hyprpy";
+    license = licenses.mit;
+    maintainers = with lib.maintainers; [ ulinja ];
+    changelog = "https://github.com/ulinja/hyprpy/blob/v${version}/CHANGELOG.md";
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0b97a88a7f24..660814f294a0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6278,6 +6278,8 @@ self: super: with self; {
 
   hyppo = callPackage ../development/python-modules/hyppo { };
 
+  hyprpy = callPackage ../development/python-modules/hyprpy { };
+
   hyrule = callPackage ../development/python-modules/hyrule { };
 
   i2c-tools = callPackage ../development/python-modules/i2c-tools {
