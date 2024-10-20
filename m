From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.albumentations: don't check for updates
Date: Sun, 20 Oct 2024 17:08:04 +0000
Message-ID: <350060.patch.1efb386d68a5@nixpkgs.nixlore.dev>
In-Reply-To: <350060@nixpkgs.nixlore.dev>
References: <350060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350060/commits/1efb386d68a53cff7dddae20b3aaba69547dc422
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/albumentations/default.nix        |  4 ++++
 .../albumentations/dont-check-for-updates.patch      | 12 ++++++++++++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/development/python-modules/albumentations/dont-check-for-updates.patch

diff --git a/pkgs/development/python-modules/albumentations/default.nix b/pkgs/development/python-modules/albumentations/default.nix
index 65a26d13baa0..200b56ee89e1 100644
--- a/pkgs/development/python-modules/albumentations/default.nix
+++ b/pkgs/development/python-modules/albumentations/default.nix
@@ -42,6 +42,10 @@ buildPythonPackage rec {
     hash = "sha256-4JOqaSpBXSrAR3qrOeab+PvhXPcoEnblO0n9TSqW0bY=";
   };
 
+  patches = [
+    ./dont-check-for-updates.patch
+  ];
+
   pythonRemoveDeps = [ "opencv-python" ];
 
   build-system = [ setuptools ];
diff --git a/pkgs/development/python-modules/albumentations/dont-check-for-updates.patch b/pkgs/development/python-modules/albumentations/dont-check-for-updates.patch
new file mode 100644
index 000000000000..617ce259ca2b
--- /dev/null
+++ b/pkgs/development/python-modules/albumentations/dont-check-for-updates.patch
@@ -0,0 +1,12 @@
+diff --git a/albumentations/__init__.py b/albumentations/__init__.py
+index 0b3b531..7c69c65 100644
+--- a/albumentations/__init__.py
++++ b/albumentations/__init__.py
+@@ -7,7 +7,3 @@ from .augmentations import *
+ from .core.composition import *
+ from .core.serialization import *
+ from .core.transforms_interface import *
+-
+-# Perform the version check after all other initializations
+-if os.getenv("NO_ALBUMENTATIONS_UPDATE", "").lower() not in {"true", "1"}:
+-    check_for_updates()
