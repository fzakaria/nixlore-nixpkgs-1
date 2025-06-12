From: "Lein Matsumaru" <applePrincess@applePrincess.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pycasbin: rename to python3Packages.pycasbin
Date: Thu, 12 Jun 2025 05:45:15 +0000
Message-ID: <416051.patch.efd45be8b710@nixpkgs.nixlore.dev>
In-Reply-To: <416051@nixpkgs.nixlore.dev>
References: <416051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416051/commits/efd45be8b7107fbc114ff18081ef0c3783aefc08
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/casbin/default.nix         | 44 -------------------
 .../python-modules/pycasbin/default.nix       | 44 +++++++++++++++++++
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +-
 4 files changed, 47 insertions(+), 46 deletions(-)
 delete mode 100644 pkgs/development/python-modules/casbin/default.nix
 create mode 100644 pkgs/development/python-modules/pycasbin/default.nix

diff --git a/pkgs/development/python-modules/casbin/default.nix b/pkgs/development/python-modules/casbin/default.nix
deleted file mode 100644
index 591202dcb05b..000000000000
--- a/pkgs/development/python-modules/casbin/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  pytestCheckHook,
-  pythonOlder,
-  setuptools,
-  simpleeval,
-  wcmatch,
-}:
-
-buildPythonPackage rec {
-  pname = "casbin";
-  version = "1.45.0";
-  pyproject = true;
-
-  disabled = pythonOlder "3.6";
-
-  src = fetchFromGitHub {
-    owner = "casbin";
-    repo = "pycasbin";
-    tag = "v${version}";
-    hash = "sha256-pErgGW9zSux2ki7WItHjkMncC2kiuxcRkcGmCtFUtCo=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    simpleeval
-    wcmatch
-  ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  pythonImportsCheck = [ "casbin" ];
-
-  meta = with lib; {
-    description = "Authorization library that supports access control models like ACL, RBAC and ABAC";
-    homepage = "https://github.com/casbin/pycasbin";
-    changelog = "https://github.com/casbin/pycasbin/blob/${src.tag}/CHANGELOG.md";
-    license = licenses.asl20;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/development/python-modules/pycasbin/default.nix b/pkgs/development/python-modules/pycasbin/default.nix
new file mode 100644
index 000000000000..40129fd8e1fb
--- /dev/null
+++ b/pkgs/development/python-modules/pycasbin/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  pythonOlder,
+  setuptools,
+  simpleeval,
+  wcmatch,
+}:
+
+buildPythonPackage rec {
+  pname = "pycasbin";
+  version = "1.45.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchFromGitHub {
+    owner = "casbin";
+    repo = "pycasbin";
+    tag = "v${version}";
+    hash = "sha256-pErgGW9zSux2ki7WItHjkMncC2kiuxcRkcGmCtFUtCo=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    simpleeval
+    wcmatch
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "casbin" ];
+
+  meta = with lib; {
+    description = "Authorization library that supports access control models like ACL, RBAC and ABAC";
+    homepage = "https://github.com/casbin/pycasbin";
+    changelog = "https://github.com/casbin/pycasbin/blob/${src.tag}/CHANGELOG.md";
+    license = licenses.asl20;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index f81fd21c3f8a..ec9343a76b3c 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -134,6 +134,7 @@ mapAliases ({
   caffeWithCuda = throw "caffeWithCuda has been removed, as it was broken and required CUDA 10"; # Added 2024-11-20
   can = python-can; # added 2024-08-12
   carrot = throw "carrot has been removed, as its development was discontinued in 2012"; # added 2022-01-18
+  casbin = pycasbin; # added 2025-06-12
   case = throw "case has been removed, since it is an unused leaf package with a dependency on the nose test framework"; # added 2024-07-08
   cchardet = faust-cchardet; # added 2023-03-02
   cepa = throw "cepa has been removed, as onionshare switched back to stem"; # added 2024-05-07
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e327dbd06cb2..d4f4ae749d4d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2275,8 +2275,6 @@ self: super: with self; {
     }
   );
 
-  casbin = callPackage ../development/python-modules/casbin { };
-
   case-converter = callPackage ../development/python-modules/case-converter { };
 
   cashaddress = callPackage ../development/python-modules/cashaddress { };
@@ -12219,6 +12217,8 @@ self: super: with self; {
 
   pycarwings2 = callPackage ../development/python-modules/pycarwings2 { };
 
+  pycasbin = callPackage ../development/python-modules/pycasbin { };
+
   pycatch22 = callPackage ../development/python-modules/pycatch22 { };
 
   pycategories = callPackage ../development/python-modules/pycategories { };
