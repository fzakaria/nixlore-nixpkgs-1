From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/34] python3Packages.base32-crockford: init at 0.3.0
Date: Sat, 09 Nov 2024 20:02:31 +0000
Message-ID: <354836.patch.f1fc037786f0@nixpkgs.nixlore.dev>
In-Reply-To: <354836@nixpkgs.nixlore.dev>
References: <354836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354836/commits/f1fc037786f0b2649e01225d0437372dd082fe5b
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../base32-crockford/default.nix              | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/base32-crockford/default.nix

diff --git a/pkgs/development/python-modules/base32-crockford/default.nix b/pkgs/development/python-modules/base32-crockford/default.nix
new file mode 100644
index 000000000000..eacc0039938f
--- /dev/null
+++ b/pkgs/development/python-modules/base32-crockford/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "base32-crockford";
+  version = "0.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jbittel";
+    repo = "base32-crockford";
+    rev = "refs/tags/${version}";
+    hash = "sha256-Msy5xHG0mIm8CEEvUVOmczAndjpyp9ZakHrqc9LxKAs=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pytestFlagsArray = [ "test.py" ];
+
+  pythonImportsCheck = [ "base32_crockford" ];
+
+  meta = {
+    description = "Python implementation of Douglas Crockford's base32 encoding scheme";
+    homepage = "https://github.com/jbittel/base32-crockford";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ pyrox0 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6c73f5f5f2e4..503e3b9f71e9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1494,6 +1494,8 @@ self: super: with self; {
 
   base2048 = callPackage ../development/python-modules/base2048 { };
 
+  base32-crockford = callPackage ../development/python-modules/base32-crockford { };
+
   base36 = callPackage ../development/python-modules/base36 { };
 
   base58 = callPackage ../development/python-modules/base58 { };
