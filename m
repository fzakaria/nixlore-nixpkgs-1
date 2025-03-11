From: "0xthefr34k" <tayayassine6@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] 4.3.9 -> 4.3.10
Date: Tue, 11 Mar 2025 20:24:50 +0000
Message-ID: <389069.patch.7ac0faff39b8@nixpkgs.nixlore.dev>
In-Reply-To: <389069@nixpkgs.nixlore.dev>
References: <389069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389069/commits/7ac0faff39b85d3fcb2889e49ca22549d9fab9b6
X-GitHub-Login: 0xTheFr34k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exegol/package.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ex/exegol/package.nix b/pkgs/by-name/ex/exegol/package.nix
index 5a1b997d84ea..db4ef4a0e90a 100644
--- a/pkgs/by-name/ex/exegol/package.nix
+++ b/pkgs/by-name/ex/exegol/package.nix
@@ -6,12 +6,21 @@
 }:
 python3.pkgs.buildPythonApplication rec {
   pname = "exegol";
-  version = "4.3.9";
-  format = "setuptools";
+  version = "4.3.10";
+  format = "pyproject";
 
   # Project has no unit tests
   doCheck = false;
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace 'rich~=13.7.1' 'rich>=13.7.1'
+  '';
+
+  nativeBuildInputs = with python3.pkgs; [
+    pdm-backend
+  ];
+
   propagatedBuildInputs =
     with python3.pkgs;
     [
@@ -26,7 +35,7 @@ python3.pkgs.buildPythonApplication rec {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-CoPQMEk8eagYU/TfaPAM6ItfSCZbrvzUww8H9ND8VUk=";
+    hash = "sha256-BtOW7EBbFil7yyhL6uayTUUkDldI8+xxolfQZtX+00c=";
   };
 
   meta = with lib; {
@@ -46,6 +55,7 @@ python3.pkgs.buildPythonApplication rec {
     maintainers = with maintainers; [
       _0b11stan
       charB66
+      0xthefr34k
     ];
   };
 }
