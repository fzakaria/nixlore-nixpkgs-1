From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python312Packages.binwalk: 2.3.4 -> 2.4.1
Date: Sun, 12 May 2024 19:45:28 +0000
Message-ID: <311156.patch.7a4e6733ac27@nixpkgs.nixlore.dev>
In-Reply-To: <311156@nixpkgs.nixlore.dev>
References: <311156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311156/commits/7a4e6733ac27ca47dc23db326b97634fd985d422
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates to the community supported fork of binwalk, and modernizes the
code to modern Nix Python packaging standards.
---
 pkgs/development/python-modules/binwalk/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/binwalk/default.nix b/pkgs/development/python-modules/binwalk/default.nix
index 844765011ca6..9dd70114ed9b 100644
--- a/pkgs/development/python-modules/binwalk/default.nix
+++ b/pkgs/development/python-modules/binwalk/default.nix
@@ -37,7 +37,7 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  propagatedBuildInputs =
+  dependencies =
     [
       zlib
       xz
@@ -75,11 +75,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "binwalk" ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/OSPG/binwalk";
     description = "Tool for searching a given binary image for embedded files";
     mainProgram = "binwalk";
-    maintainers = [ maintainers.koral ];
-    license = licenses.mit;
+    maintainers = with lib.maintainers; [ koral ];
+    license = lib.licenses.mit;
   };
 }
