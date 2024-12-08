From: "countingbeeps" <gamedungeon@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python312Packages.apksigtool: init at 0.1.0
Date: Sun, 08 Dec 2024 01:58:29 +0000
Message-ID: <363017.patch.5727d2d25972@nixpkgs.nixlore.dev>
In-Reply-To: <363017@nixpkgs.nixlore.dev>
References: <363017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363017/commits/5727d2d25972e49e7744da192ccf39a74b3dceae
X-GitHub-Login: GameDungeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/apksigtool/default.nix     | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/apksigtool/default.nix

diff --git a/pkgs/development/python-modules/apksigtool/default.nix b/pkgs/development/python-modules/apksigtool/default.nix
new file mode 100644
index 000000000000..0115d8cabd26
--- /dev/null
+++ b/pkgs/development/python-modules/apksigtool/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  setuptools,
+
+  asn1crypto,
+  click,
+  apksigcopier,
+  cryptography,
+  pyasn1,
+  pyasn1-modules,
+  simplejson,
+}:
+
+buildPythonPackage rec {
+  pname = "apksigtool";
+  version = "0.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "obfusk";
+    repo = "apksigtool";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-22dQLH9iMy+UqC90fGZ0STpU55+922SzQTR+dztl6R8=";
+  };
+
+  build-system = [ setuptools ];
+
+  propagatedBuildInputs = [
+    asn1crypto
+    apksigcopier
+    click
+    cryptography
+    pyasn1
+    pyasn1-modules
+    simplejson
+  ];
+
+  pythonImportsCheck = [ "apksigtool" ];
+
+  meta = {
+    description = "Parse android APK Signing Blocks and verify APK signatures";
+    homepage = "https://github.com/obfusk/apksigtool/";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ gamedungeon ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e4a9af5b2edd..d9f5481afd34 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -724,6 +724,8 @@ self: super: with self; {
 
   apkit = callPackage ../development/python-modules/apkit { };
 
+  apksigtool = callPackage ../development/python-modules/apksigtool { };
+
   aplpy = callPackage ../development/python-modules/aplpy { };
 
   apollo-fpga = callPackage ../development/python-modules/apollo-fpga { };
