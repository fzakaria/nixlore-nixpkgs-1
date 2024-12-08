From: "Will Lucas" <mevatron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.bk7231tools: init at 2.0.2
Date: Sun, 08 Dec 2024 21:21:34 +0000
Message-ID: <363371.patch.46188b82175b@nixpkgs.nixlore.dev>
In-Reply-To: <363371@nixpkgs.nixlore.dev>
References: <363371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363371/commits/46188b82175b9061cb31f42cc37e25b85ae21e24
X-GitHub-Login: mevatron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bk7231tools/default.nix    | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/bk7231tools/default.nix

diff --git a/pkgs/development/python-modules/bk7231tools/default.nix b/pkgs/development/python-modules/bk7231tools/default.nix
new file mode 100644
index 000000000000..cde2416c8126
--- /dev/null
+++ b/pkgs/development/python-modules/bk7231tools/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  pycryptodome,
+  py-datastruct,
+  pyserial,
+}:
+
+buildPythonPackage rec {
+  pname = "bk7231tools";
+  version = "2.0.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "tuya-cloudcutter";
+    repo = "bk7231tools";
+    tag = "v${version}";
+    hash = "sha256-Ag63VNBSKEPDaxhS40SVB8rKIJRS1IsrZ9wSD0FglSU=";
+  };
+
+  pythonRelaxDeps = [
+    "pycryptodome"
+    "py-datastruct"
+    "pyserial"
+  ];
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    pycryptodome
+    py-datastruct
+    pyserial
+  ];
+
+  pythonImportsCheck = [ "bk7231tools" ];
+
+  meta = {
+    description = "Tools to interact with and analyze artifacts for BK7231 MCUs";
+    homepage = "https://github.com/tuya-cloudcutter/bk7231tools";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mevatron ];
+    mainProgram = "bk7231tools";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1582fc1a62c3..2e1db01a4d74 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1695,6 +1695,8 @@ self: super: with self; {
 
   bjoern = callPackage ../development/python-modules/bjoern { };
 
+  bk7231tools = callPackage ../development/python-modules/bk7231tools { };
+
   bkcharts = callPackage ../development/python-modules/bkcharts { };
 
   black = callPackage ../development/python-modules/black { };
