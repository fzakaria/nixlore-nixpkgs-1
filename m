From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3.pkgs.pysls: Fix build on Darwin
Date: Fri, 14 Mar 2025 23:48:09 +0000
Message-ID: <389972.patch.3b3b0b47462a@nixpkgs.nixlore.dev>
In-Reply-To: <389972@nixpkgs.nixlore.dev>
References: <389972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389972/commits/3b3b0b47462aea443bce9edfcb08b86aa8045695
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylsl/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pylsl/default.nix b/pkgs/development/python-modules/pylsl/default.nix
index ae0fb4a4f48e..7028dfef23f3 100644
--- a/pkgs/development/python-modules/pylsl/default.nix
+++ b/pkgs/development/python-modules/pylsl/default.nix
@@ -3,6 +3,7 @@
   liblsl,
   fetchFromGitHub,
   buildPythonPackage,
+  stdenv,
   numpy,
   setuptools,
   setuptools-scm,
@@ -23,7 +24,9 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace src/pylsl/lib/__init__.py \
-      --replace "def find_liblsl_libraries(verbose=False):" "$(echo -e "def find_liblsl_libraries(verbose=False):\n    yield '${liblsl}/lib/liblsl.so'")"
+      --replace "def find_liblsl_libraries(verbose=False):" "$(echo -e "def find_liblsl_libraries(verbose=False):\n    yield '${liblsl}/lib/liblsl.${
+        if stdenv.hostPlatform.isDarwin then "dylib" else "so"
+      }'")"
   '';
 
   build-system = [
