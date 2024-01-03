From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] normcap: 0.4.4 -> 0.5.2
Date: Wed, 03 Jan 2024 08:43:57 +0000
Message-ID: <278448.patch.1371fc6854f5@nixpkgs.nixlore.dev>
In-Reply-To: <278448@nixpkgs.nixlore.dev>
References: <278448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278448/commits/1371fc6854f5fd999676159549d36b62396d81bd
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/normcap/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/no/normcap/package.nix b/pkgs/by-name/no/normcap/package.nix
index 8db68e9ae7e2..27ff118ed9a7 100644
--- a/pkgs/by-name/no/normcap/package.nix
+++ b/pkgs/by-name/no/normcap/package.nix
@@ -25,7 +25,7 @@ in
 
 ps.buildPythonApplication rec {
   pname = "normcap";
-  version = "0.4.4";
+  version = "0.5.2";
   format = "pyproject";
 
   disabled = ps.pythonOlder "3.9";
@@ -34,7 +34,7 @@ ps.buildPythonApplication rec {
     owner = "dynobo";
     repo = "normcap";
     rev = "refs/tags/v${version}";
-    hash = "sha256-dShtmoqS9TC3PHuwq24OEOhYfBHGhDCma8Du8QCkFuI=";
+    hash = "sha256-WkC9sdi6fKEHnf2j+p8KjO+MNbHWDYn5HnjeYBZLUj4==";
   };
 
   pythonRemoveDeps = [
@@ -43,11 +43,13 @@ ps.buildPythonApplication rec {
 
   nativeBuildInputs = [
     ps.pythonRelaxDepsHook
-    ps.poetry-core
+    ps.hatchling
   ];
 
   propagatedBuildInputs = [
     ps.pyside6
+    ps.babel
+    ps.toml
   ];
 
   preFixup = ''
@@ -61,6 +63,7 @@ ps.buildPythonApplication rec {
   nativeCheckInputs = wrapperDeps ++ [
     ps.pytestCheckHook
     ps.pytest-qt
+    ps.pytest-cov
     ps.toml
   ] ++ lib.optionals stdenv.isLinux [
     ps.pytest-xvfb
