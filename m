From: "Valentine Briese" <valentinegb@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pymp4: init at 1.4.0
Date: Sat, 24 May 2025 01:58:49 +0000
Message-ID: <410377.patch.8f15d6bf918b@nixpkgs.nixlore.dev>
In-Reply-To: <410377@nixpkgs.nixlore.dev>
References: <410377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410377/commits/8f15d6bf918b3b4f3c94f34a59edc19f8ac9722d
X-GitHub-Login: valentinegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymp4/default.nix          | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/pymp4/default.nix

diff --git a/pkgs/development/python-modules/pymp4/default.nix b/pkgs/development/python-modules/pymp4/default.nix
new file mode 100644
index 000000000000..f3c5c5d9ee5c
--- /dev/null
+++ b/pkgs/development/python-modules/pymp4/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchPypi,
+
+  # build-system
+  poetry-core,
+
+  # nativeCheckInputs
+  pytestCheckHook,
+}:
+buildPythonPackage rec {
+  pname = "pymp4";
+  version = "1.4.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "beardypig";
+    repo = "pymp4";
+    rev = "v${version}";
+    hash = "sha256-gX9ovkA5+siYXmZ+StyQHRKrqS0NkKw0c/0SeUFcOqU=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    # pymp4 (as of v1.4.0) requires exactly v2.8.8 of construct
+    (buildPythonPackage rec {
+      pname = "construct";
+      version = "2.8.8";
+
+      src = fetchPypi {
+        inherit pname version;
+        hash = "sha256-G4S4FH9v0VvPZLc3w+isUQCBGtgMgwy0slRRQFEcQVc=";
+      };
+    })
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = {
+    description = "MP4 parser and toolkit";
+    homepage = "https://github.com/beardypig/pymp4";
+    changelog = "https://github.com/beardypig/pymp4/releases/tag/v${version}";
+    license = with lib.licenses; [ asl20 ];
+    maintainers = with lib.maintainers; [ valentinegb ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b464469fa31f..3e37f49fd5c8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12864,6 +12864,8 @@ self: super: with self; {
 
   pymorphy3-dicts-uk = callPackage ../development/python-modules/pymorphy3/dicts-uk.nix { };
 
+  pymp4 = callPackage ../development/python-modules/pymp4 { };
+
   pympler = callPackage ../development/python-modules/pympler { };
 
   pymsgbox = callPackage ../development/python-modules/pymsgbox { };
