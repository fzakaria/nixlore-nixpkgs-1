From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] python3Packages.cocotb: remove outdated patches
Date: Fri, 04 Jul 2025 14:14:40 +0000
Message-ID: <422428.patch.c561071a0d60@nixpkgs.nixlore.dev>
In-Reply-To: <422428@nixpkgs.nixlore.dev>
References: <422428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422428/commits/c561071a0d6035ebd93845e94ec0c7ebfb2863be
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cocotb/default.nix         | 23 +++----------------
 1 file changed, 3 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/python-modules/cocotb/default.nix b/pkgs/development/python-modules/cocotb/default.nix
index a0503df66dc0..207ecc4d764a 100644
--- a/pkgs/development/python-modules/cocotb/default.nix
+++ b/pkgs/development/python-modules/cocotb/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
-  setuptools-scm,
   cocotb-bus,
   find-libpython,
   pytestCheckHook,
@@ -16,7 +15,7 @@
 buildPythonPackage rec {
   pname = "cocotb";
   version = "1.9.2";
-  format = "setuptools";
+  pyproject = true;
 
   # pypi source doesn't include tests
   src = fetchFromGitHub {
@@ -26,25 +25,9 @@ buildPythonPackage rec {
     hash = "sha256-7KCo7g2I1rfm8QDHRm3ZKloHwjDIICnJCF8KhaFdvqY=";
   };
 
-  nativeBuildInputs = [ setuptools-scm ];
+  build-system = [ setuptools ];
 
-  buildInputs = [ setuptools ];
-  propagatedBuildInputs = [ find-libpython ];
-
-  postPatch = ''
-    patchShebangs bin/*.py
-
-    # POSIX portability (TODO: upstream this)
-    for f in \
-      cocotb/share/makefiles/Makefile.* \
-      cocotb/share/makefiles/simulators/Makefile.*
-    do
-      substituteInPlace $f --replace 'shell which' 'shell command -v'
-    done
-
-    # remove circular dependency cocotb-bus from setup.py
-    substituteInPlace setup.py --replace "'cocotb-bus<1.0'" ""
-  '';
+  dependencies = [ find-libpython ];
 
   disabledTests = [
     # https://github.com/cocotb/cocotb/commit/425e1edb8e7133f4a891f2f87552aa2748cd8d2c#diff-4df986cbc2b1a3f22172caea94f959d8fcb4a128105979e6e99c68139469960cL33
