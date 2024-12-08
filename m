From: "Will Lucas" <mevatron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.py-datastruct: init at 1.1.0
Date: Sun, 08 Dec 2024 21:21:33 +0000
Message-ID: <363371.patch.b24892b5b2a0@nixpkgs.nixlore.dev>
In-Reply-To: <363371@nixpkgs.nixlore.dev>
References: <363371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363371/commits/b24892b5b2a0e7f208874cef8acc03288aa010ef
X-GitHub-Login: mevatron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/py-datastruct/default.nix  | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/py-datastruct/default.nix

diff --git a/pkgs/development/python-modules/py-datastruct/default.nix b/pkgs/development/python-modules/py-datastruct/default.nix
new file mode 100644
index 000000000000..e735eacb5a56
--- /dev/null
+++ b/pkgs/development/python-modules/py-datastruct/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+}:
+
+buildPythonPackage rec {
+  pname = "py-datastruct";
+  version = "1.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "kuba2k2";
+    repo = "datastruct";
+    tag = "v${version}";
+    hash = "sha256-KEIvibGnQnIDMpmodWN2Az/ypc37ZyGvgVPC7voFmlA=";
+  };
+
+  build-system = [ poetry-core ];
+
+  pythonImportsCheck = [ "datastruct" ];
+
+  # Add nativeCheckInputs = [ pytestCheckHook ]; once we update to v2.0.0 tag and remove below line
+  doCheck = false;
+
+  meta = {
+    description = "Combination of struct and dataclasses for easy parsing of binary formats";
+    homepage = "https://github.com/kuba2k2/datastruct";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mevatron ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fa5fc3f488fb..1582fc1a62c3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9380,6 +9380,8 @@ self: super: with self; {
 
   py-ccm15 = callPackage ../development/python-modules/py-ccm15 { };
 
+  py-datastruct = callPackage ../development/python-modules/py-datastruct { };
+
   py-deprecate = callPackage ../development/python-modules/py-deprecate { };
 
   py-ecc = callPackage ../development/python-modules/py-ecc { };
