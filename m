From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python312Packages.cache: init at 1.0.3
Date: Sat, 30 Nov 2024 12:19:38 +0000
Message-ID: <360391.patch.f02092f1875b@nixpkgs.nixlore.dev>
In-Reply-To: <360391@nixpkgs.nixlore.dev>
References: <360391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360391/commits/f02092f1875bed51c9562b529385ce1393665e9f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Module for caching

https://github.com/jneen/python-cache
---
 .../python-modules/cache/default.nix          | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/cache/default.nix

diff --git a/pkgs/development/python-modules/cache/default.nix b/pkgs/development/python-modules/cache/default.nix
new file mode 100644
index 000000000000..678b394b5a67
--- /dev/null
+++ b/pkgs/development/python-modules/cache/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "cache";
+  version = "1.0.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jneen";
+    repo = "python-cache";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-vfVNo2B9fnjyjgR7cGrcsi9srWcTs3s8fhmvNF8okN0=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "cache" ];
+
+  disabledTests = [
+    # Tests are out-dated
+    "test_arguments"
+    "test_hash_arguments"
+  ];
+
+  meta = {
+    description = "Module for caching";
+    homepage = "https://github.com/jneen/python-cache";
+    changelog = "https://github.com/jneen/python-cache/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 033bb020cc06..e3a86b7e7a0e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1974,6 +1974,8 @@ self: super: with self; {
 
   bz2file = callPackage ../development/python-modules/bz2file { };
 
+  cache = callPackage ../development/python-modules/cache { };
+
   cachecontrol = callPackage ../development/python-modules/cachecontrol { };
 
   cached-ipaddress = callPackage ../development/python-modules/cached-ipaddress { };
