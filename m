From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.standard-imghdr: init at 3.13.0
Date: Fri, 27 Dec 2024 09:35:49 +0000
Message-ID: <368512.patch.c6e8d59249ed@nixpkgs.nixlore.dev>
In-Reply-To: <368512@nixpkgs.nixlore.dev>
References: <368512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368512/commits/c6e8d59249ed4a50466931f3682bc6028dbea65b
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../standard-imghdr/default.nix               | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/standard-imghdr/default.nix

diff --git a/pkgs/development/python-modules/standard-imghdr/default.nix b/pkgs/development/python-modules/standard-imghdr/default.nix
new file mode 100644
index 000000000000..b4522607fa17
--- /dev/null
+++ b/pkgs/development/python-modules/standard-imghdr/default.nix
@@ -0,0 +1,38 @@
+{
+  buildPythonPackage,
+  lib,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+  pythonOlder,
+}:
+
+buildPythonPackage rec {
+  pname = "standard-imghdr";
+  version = "3.13.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "youknowone";
+    repo = "python-deadlib";
+    tag = "v${version}";
+    hash = "sha256-vhGFTd1yXL4Frqli5D1GwOatwByDjvcP8sxgkdu6Jqg=";
+  };
+
+  sourceRoot = "${src.name}/imghdr";
+
+  build-system = [
+    setuptools
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    homepage = "https://github.com/youknowone/python-deadlib";
+    maintainers = with lib.maintainers; [ bot-wxt1221 ];
+    description = "Standard library imghdr redistribution";
+    license = lib.licenses.psfl;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 78a8674d3e1d..2d8236b2e2b1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15427,6 +15427,8 @@ self: super: with self; {
 
   stamina = callPackage ../development/python-modules/stamina { };
 
+  standard-imghdr = if pythonOlder "3.13" then null else callPackage ../development/python-modules/standard-imghdr { };
+
   stanio = callPackage ../development/python-modules/stanio { };
 
   stanza = callPackage ../development/python-modules/stanza { };
