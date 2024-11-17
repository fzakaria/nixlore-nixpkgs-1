From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.inject: init at 5.2.1
Date: Sun, 17 Nov 2024 01:04:19 +0000
Message-ID: <356609.patch.3b48d0996c2f@nixpkgs.nixlore.dev>
In-Reply-To: <356609@nixpkgs.nixlore.dev>
References: <356609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356609/commits/3b48d0996c2f3d3dbd8126e9a29903871e2c2afe
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/inject/default.nix         | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/inject/default.nix

diff --git a/pkgs/development/python-modules/inject/default.nix b/pkgs/development/python-modules/inject/default.nix
new file mode 100644
index 000000000000..20c1a2d3395c
--- /dev/null
+++ b/pkgs/development/python-modules/inject/default.nix
@@ -0,0 +1,43 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatch-vcs,
+  hatchling,
+  lib,
+  nix-update-script,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "inject";
+  version = "5.2.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ivankorobkov";
+    repo = "python-inject";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-Ws296ESjb+a322imiRRWTS43w32rJc/7Y//OBQXOwnw=";
+  };
+
+  build-system = [
+    hatchling
+    hatch-vcs
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "inject" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Python dependency injection framework";
+    homepage = "https://github.com/ivankorobkov/python-inject";
+    changelog = "https://github.com/ivankorobkov/python-inject/blob/${version}/CHANGES.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ perchun ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 80cf4c5e1fee..fdfe2a7861be 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6224,6 +6224,8 @@ self: super: with self; {
 
   iniparse = callPackage ../development/python-modules/iniparse { };
 
+  inject = callPackage ../development/python-modules/inject { };
+
   injector = callPackage ../development/python-modules/injector { };
 
   inkbird-ble = callPackage ../development/python-modules/inkbird-ble { };
