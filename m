From: =?utf-8?q?Viorel-C=C4=83t=C4=83lin_R=C4=83pi=C8=9Beanu?= <rapiteanu.catalin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zephyr-python-api: modernize code
Date: Tue, 10 Dec 2024 13:52:09 +0000
Message-ID: <363928.patch.f80685980500@nixpkgs.nixlore.dev>
In-Reply-To: <363928@nixpkgs.nixlore.dev>
References: <363928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363928/commits/f80685980500d9fa840cbf25a6e46e61845a808d
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the python recipe to the new nixpkgs standard.
---
 .../python-modules/zephyr-python-api/default.nix            | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/zephyr-python-api/default.nix b/pkgs/development/python-modules/zephyr-python-api/default.nix
index 9c6b37486336..87c113d99245 100644
--- a/pkgs/development/python-modules/zephyr-python-api/default.nix
+++ b/pkgs/development/python-modules/zephyr-python-api/default.nix
@@ -9,7 +9,7 @@
 buildPythonPackage rec {
   pname = "zephyr-python-api";
   version = "0.1.0";
-  format = "pyproject";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "zephyr_python_api";
@@ -17,9 +17,9 @@ buildPythonPackage rec {
     hash = "sha256-YupGiybfhwb+I4ofr6RNBzS6LQfx5BQD/SU5nYrnqFk=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [ requests ];
+  dependencies = [ requests ];
 
   # No tests in archive
   doCheck = false;
