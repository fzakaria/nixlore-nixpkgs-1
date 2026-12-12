From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] python3Packages.filelock: 4.2.6 -> 4.3.3
Date: Sat, 12 Dec 2026 15:19:27 +0000
Message-ID: <601400.patch.29b9e0631572@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/29b9e06315723d5c025119c46fcfb59e12a4197f
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151927.G53eIhbLVGNcA8qymD2BrhrTewfLHUmMN63XWTiMxBQ@z>

Diff: https://github.com/tox-dev/filelock/compare/4.2.6...4.3.3

Changelog: https://github.com/tox-dev/filelock/blob/4.3.3/docs/changelog.rst
---
 .../python-modules/filelock/default.nix       | 23 +++++++++++++------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/filelock/default.nix b/pkgs/development/python-modules/filelock/default.nix
index 9a64e6a18183..0c7e64cfc903 100644
--- a/pkgs/development/python-modules/filelock/default.nix
+++ b/pkgs/development/python-modules/filelock/default.nix
@@ -14,16 +14,23 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "filelock";
-  version = "4.2.6";
+  version = "4.3.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tox-dev";
     repo = "filelock";
     tag = finalAttrs.version;
-    hash = "sha256-JGmjNe6Q+QZ2cAxbhbZDCwT6u4AU+LVp5K0FJIlYHbk=";
+    hash = "sha256-AI4N1G4CMdUnpzlvcCUCzqQmzK/TsdBl9c/Y3GHKHm4=";
   };
 
+  postPatch = ''
+    # adding python-sbom to build-system would cause infinite recursion
+    substituteInPlace pyproject.toml \
+      --replace-fail '"python-sbom[hatch]>=0.1.2",' "" \
+      --replace-fail 'build.hooks.python-sbom = {}' ""
+  '';
+
   build-system = [
     hatch-fancy-pypi-readme
     hatchling
@@ -41,11 +48,13 @@ buildPythonPackage (finalAttrs: {
 
   disabledTestPaths = [
     # Circular dependency with virtualenv
-    "tests/test_virtualenv.py"
-    # Very prone to timeouts on busy machines
-    "tests/test_filelock.py"
-    "tests/test_read_write.py"
-    "tests/test_strict_soft_failures.py"
+    "tests/test_installed_package.py"
+  ];
+
+  disabledTests = [
+    # tries to create a hard link from /build to /tmp:
+    #     OSError: [Errno 18] Invalid cross-device link
+    "test_read_write_lock_checks_owner_of_reused_probe"
   ];
 
   doCheck = !stdenv.hostPlatform.isFreeBSD;
