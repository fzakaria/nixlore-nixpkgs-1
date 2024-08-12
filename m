From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/29] python311Packages.nix-kernel: modernize
Date: Mon, 12 Aug 2024 00:50:19 +0000
Message-ID: <334019.patch.48b72b80d96e@nixpkgs.nixlore.dev>
In-Reply-To: <334019@nixpkgs.nixlore.dev>
References: <334019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334019/commits/48b72b80d96e14c6ad8215eed249a2de49b36860
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nix-kernel/default.nix           | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/nix-kernel/default.nix b/pkgs/development/python-modules/nix-kernel/default.nix
index 5c4b270d2e7a..a14a12b5b4f0 100644
--- a/pkgs/development/python-modules/nix-kernel/default.nix
+++ b/pkgs/development/python-modules/nix-kernel/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   isPy3k,
   pexpect,
   notebook,
@@ -11,7 +12,7 @@
 buildPythonPackage rec {
   pname = "nix-kernel";
   version = "unstable-2020-04-26";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = !isPy3k;
 
@@ -24,14 +25,16 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace nix-kernel/kernel.py \
-      --replace "'nix'" "'${nix}/bin/nix'" \
-      --replace "'nix repl'" "'${nix}/bin/nix repl'"
+      --replace-fail "'nix'" "'${nix}/bin/nix'" \
+      --replace-fail "'nix repl'" "'${nix}/bin/nix repl'"
 
     substituteInPlace setup.py \
-      --replace "cmdclass={'install': install_with_kernelspec}," ""
+      --replace-fail "cmdclass={'install': install_with_kernelspec}," ""
   '';
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     pexpect
     notebook
   ];
