From: "MithicSpirit" <rpc01234@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.oddsprout: 0.1.1 -> 0.1.2
Date: Sun, 26 Jan 2025 22:48:03 +0000
Message-ID: <377152.patch.b50e89f410ae@nixpkgs.nixlore.dev>
In-Reply-To: <377152@nixpkgs.nixlore.dev>
References: <377152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377152/commits/b50e89f410ae7db197a40debe9932ac1645ec3f7
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also adds `oddsprout` as an application.
---
 pkgs/by-name/od/oddsprout/package.nix         |  5 +++++
 .../python-modules/oddsprout/default.nix      | 22 +++++--------------
 2 files changed, 10 insertions(+), 17 deletions(-)
 create mode 100644 pkgs/by-name/od/oddsprout/package.nix

diff --git a/pkgs/by-name/od/oddsprout/package.nix b/pkgs/by-name/od/oddsprout/package.nix
new file mode 100644
index 000000000000..d02f1bf46af7
--- /dev/null
+++ b/pkgs/by-name/od/oddsprout/package.nix
@@ -0,0 +1,5 @@
+{
+  python3Packages,
+}:
+
+python3Packages.toPythonApplication python3Packages.oddsprout
diff --git a/pkgs/development/python-modules/oddsprout/default.nix b/pkgs/development/python-modules/oddsprout/default.nix
index d967ab167391..6aaf0535a412 100644
--- a/pkgs/development/python-modules/oddsprout/default.nix
+++ b/pkgs/development/python-modules/oddsprout/default.nix
@@ -2,8 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch2,
-  poetry-core,
+  hatchling,
   pytestCheckHook,
   pythonOlder,
   dahlia,
@@ -12,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "oddsprout";
-  version = "0.1.1";
+  version = "0.1.2";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -21,28 +20,16 @@ buildPythonPackage rec {
     owner = "trag1c";
     repo = "oddsprout";
     tag = "v${version}";
-    hash = "sha256-BOUYq4yny3ScgzCzx2cpeK4e7nxxwTj8mJ42nr59mFA=";
+    hash = "sha256-RfAU3/Je3aC8JjQ51DqRCSAIfW2tQmQPP6G0/bfa1ZE=";
   };
 
-  build-system = [ poetry-core ];
+  build-system = [ hatchling ];
 
   dependencies = [
     dahlia
     ixia
   ];
 
-  patches = [
-    # https://github.com/trag1c/oddsprout/pull/8
-    (fetchpatch2 {
-      name = "allow-periods-in-path.patch";
-      url = "https://github.com/trag1c/oddsprout/commit/59713a797e7748d48f59f92397981c93a81f2c28.patch";
-      hash = "sha256-GAIQQi5s4D6KbTSgmP2hlBizLATxtJ/hzpWqPX4O0U4=";
-    })
-  ];
-
-  # has one test `test_main_recursion_error`
-  # that has a very low (~1%) but nonzero chance to fail,
-  # this is known upstream (https://github.com/trag1c/oddsprout/issues/5)
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "oddsprout" ];
@@ -56,5 +43,6 @@ buildPythonPackage rec {
       itepastra
       sigmanificient
     ];
+    mainProgram = "oddsprout";
   };
 }
