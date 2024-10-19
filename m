From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.lcd-i2c: refactor
Date: Sat, 19 Oct 2024 15:47:19 +0000
Message-ID: <349809.patch.c922656df462@nixpkgs.nixlore.dev>
In-Reply-To: <349809@nixpkgs.nixlore.dev>
References: <349809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349809/commits/c922656df46209719c88d80a9efe40370896e568
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lcd-i2c/default.nix        | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/lcd-i2c/default.nix b/pkgs/development/python-modules/lcd-i2c/default.nix
index 27d9716cd128..554b30b9bfd0 100644
--- a/pkgs/development/python-modules/lcd-i2c/default.nix
+++ b/pkgs/development/python-modules/lcd-i2c/default.nix
@@ -1,9 +1,10 @@
 {
   lib,
-  fetchPypi,
   buildPythonPackage,
-  smbus2,
+  fetchPypi,
   poetry-core,
+  pythonOlder,
+  smbus2,
 }:
 
 buildPythonPackage rec {
@@ -11,14 +12,24 @@ buildPythonPackage rec {
   version = "0.2.3";
   pyproject = true;
 
+  disabled = pythonOlder "3.9";
+
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-NYBaCXBmuTziT0WYEqrW10HRmRy3jpjH3YWQh5Y/TdQ=";
   };
 
-  nativeBuildInputs = [ poetry-core ];
+  pythonRelaxDeps = [ "smbus2" ];
+
+  build-system = [ poetry-core ];
+
+  dependencies = [ smbus2 ];
+
+  # Module has no tests
+  doCheck = false;
 
-  propagatedBuildInputs = [ smbus2 ];
+  # Needs /dev/i2c-1
+  # pythonImportsCheck = [ "lcd_i2c" ];
 
   meta = with lib; {
     description = "Library for interacting with an I2C LCD screen through Python";
