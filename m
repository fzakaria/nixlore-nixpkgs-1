From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.dlms-cosem: refactor
Date: Sat, 29 Mar 2025 08:44:11 +0000
Message-ID: <394220.patch.fb2118dcc1aa@nixpkgs.nixlore.dev>
In-Reply-To: <394220@nixpkgs.nixlore.dev>
References: <394220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394220/commits/fb2118dcc1aa63d4a2a417e45339e73e82a94973
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dlms-cosem/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/dlms-cosem/default.nix b/pkgs/development/python-modules/dlms-cosem/default.nix
index 8a27238765a2..ed9435cc8735 100644
--- a/pkgs/development/python-modules/dlms-cosem/default.nix
+++ b/pkgs/development/python-modules/dlms-cosem/default.nix
@@ -28,9 +28,9 @@ buildPythonPackage rec {
     hash = "sha256-ZsF+GUVG9bZNZE5daROQJIZZgqpjAkB/bFyre2oGu+E=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     asn1crypto
     attrs
     cryptography
@@ -47,8 +47,8 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python module to parse DLMS/COSEM";
     homepage = "https://github.com/pwitab/dlms-cosem";
-    changelog = "https://github.com/pwitab/dlms-cosem/blob/${version}/HISTORY.md";
-    license = with licenses; [ mit ];
+    changelog = "https://github.com/pwitab/dlms-cosem/blob/${src.tag}/HISTORY.md";
+    license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };
 }
