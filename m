From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.pip-tools: fix build
Date: Sun, 21 Apr 2024 15:39:05 +0000
Message-ID: <305770.patch.69d6682b468b@nixpkgs.nixlore.dev>
In-Reply-To: <305770@nixpkgs.nixlore.dev>
References: <305770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305770/commits/69d6682b468bc200eb40ee7f71cfee6bf8bcee3d
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pip-tools/default.nix      |  4 ++--
 .../fix-setup-py-bad-syntax-detection.patch   | 21 -------------------
 2 files changed, 2 insertions(+), 23 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pip-tools/fix-setup-py-bad-syntax-detection.patch

diff --git a/pkgs/development/python-modules/pip-tools/default.nix b/pkgs/development/python-modules/pip-tools/default.nix
index 8052c574d336..ff469b003818 100644
--- a/pkgs/development/python-modules/pip-tools/default.nix
+++ b/pkgs/development/python-modules/pip-tools/default.nix
@@ -28,8 +28,6 @@ buildPythonPackage rec {
     hash = "sha256-hkgm9Qc4ZEUOJNvuuFzjkgzfsJhIo9aev1N7Uh8UvMk=";
   };
 
-  patches = [ ./fix-setup-py-bad-syntax-detection.patch ];
-
   nativeBuildInputs = [
     setuptools-scm
   ];
@@ -64,6 +62,8 @@ buildPythonPackage rec {
     "test_direct_reference_with_extras"
     "test_local_duplicate_subdependency_combined"
     "test_bad_setup_file"
+    # asserts pip behaviour, we don't pin pip
+    "test_cli_compile_all_extras_with_multiple_packages"
     # Assertion error
     "test_compile_recursive_extras"
     "test_combine_different_extras_of_the_same_package"
diff --git a/pkgs/development/python-modules/pip-tools/fix-setup-py-bad-syntax-detection.patch b/pkgs/development/python-modules/pip-tools/fix-setup-py-bad-syntax-detection.patch
deleted file mode 100644
index 6a88222139e1..000000000000
--- a/pkgs/development/python-modules/pip-tools/fix-setup-py-bad-syntax-detection.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-diff --color -ru a/piptools/scripts/compile.py b/piptools/scripts/compile.py
---- a/piptools/scripts/compile.py	2022-06-30 11:24:26.000000000 +0200
-+++ b/piptools/scripts/compile.py	2022-08-01 13:40:58.392515765 +0200
-@@ -6,7 +6,7 @@
- from typing import IO, Any, BinaryIO, List, Optional, Tuple, Union, cast
- 
- import click
--from build import BuildBackendException
-+from build import BuildException
- from build.util import project_wheel_metadata
- from click.utils import LazyFile, safecall
- from pip._internal.commands import create_command
-@@ -421,7 +421,7 @@
-                 metadata = project_wheel_metadata(
-                     os.path.dirname(os.path.abspath(src_file))
-                 )
--            except BuildBackendException as e:
-+            except (BuildException,StopIteration) as e:
-                 log.error(str(e))
-                 log.error(f"Failed to parse {os.path.abspath(src_file)}")
-                 sys.exit(2)
