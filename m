From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.python-hpilo: refactor
Date: Mon, 13 Jan 2025 09:47:58 +0000
Message-ID: <373399.patch.3ebf00684c3b@nixpkgs.nixlore.dev>
In-Reply-To: <373399@nixpkgs.nixlore.dev>
References: <373399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373399/commits/3ebf00684c3bff1d999245814ed1726dcd8d2794
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-hpilo/default.nix       | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/python-hpilo/default.nix b/pkgs/development/python-modules/python-hpilo/default.nix
index 6aeeab370c1b..5ac44afe985b 100644
--- a/pkgs/development/python-modules/python-hpilo/default.nix
+++ b/pkgs/development/python-modules/python-hpilo/default.nix
@@ -2,32 +2,37 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "python-hpilo";
   version = "4.4.3";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "seveas";
-    repo = pname;
-    rev = version;
-    sha256 = "1dk5xswydw7nmn9hlna1xca1mzcas9qv2kmid5yx8kvk3hjqci9v";
+    repo = "python-hpilo";
+    tag = version;
+    hash = "sha256-O0WGJRxzT9R9abFOsXHSiv0aFOtBWQqTrfbw5rnuZbY=";
   };
 
+  build-system = [ setuptools ];
+
   # Most tests requires an actual iLO to run
   doCheck = false;
+
   pythonImportsCheck = [ "hpilo" ];
 
   meta = with lib; {
     description = "Python module to access the HP iLO XML interface";
-    mainProgram = "hpilo_cli";
     homepage = "https://seveas.github.io/python-hpilo/";
+    changelog = "https://github.com/seveas/python-hpilo/blob/${version}/CHANGES";
     license = with licenses; [
       asl20
       gpl3Plus
     ];
     maintainers = with maintainers; [ fab ];
+    mainProgram = "hpilo_cli";
   };
 }
