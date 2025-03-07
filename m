From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.case-converter: init at 1.2.0
Date: Fri, 07 Mar 2025 16:59:50 +0000
Message-ID: <387962.patch.929153f9ddf7@nixpkgs.nixlore.dev>
In-Reply-To: <387962@nixpkgs.nixlore.dev>
References: <387962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387962/commits/929153f9ddf73bb8d17723e4c80b5261fa1d61f1
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/case-converter/default.nix | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/case-converter/default.nix

diff --git a/pkgs/development/python-modules/case-converter/default.nix b/pkgs/development/python-modules/case-converter/default.nix
new file mode 100644
index 000000000000..b3795d39494c
--- /dev/null
+++ b/pkgs/development/python-modules/case-converter/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "case-converter";
+  version = "1.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "chrisdoherty4";
+    repo = "python-case-converter";
+    tag = "v${version}";
+    hash = "sha256-PS/9Ndl3oD9zimEf819dNoSAeNJPndVjT+dkfW7FIJs=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "caseconverter" ];
+
+  doCheck = true;
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = {
+    description = "Case conversion library for Python";
+    homepage = "https://github.com/chrisdoherty4/python-case-converter";
+    changelog = "https://github.com/chrisdoherty4/python-case-converter/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sigmanificient ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cd113d17b676..1bc389344f29 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2116,6 +2116,8 @@ self: super: with self; {
 
   casbin = callPackage ../development/python-modules/casbin { };
 
+  case-converter = callPackage ../development/python-modules/case-converter { };
+
   cashaddress = callPackage ../development/python-modules/cashaddress { };
 
   cashews = callPackage ../development/python-modules/cashews {  };
