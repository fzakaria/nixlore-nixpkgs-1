From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] eigenpy: run unit tests
Date: Mon, 31 Mar 2025 23:25:55 +0000
Message-ID: <395037.patch.1dda6c175201@nixpkgs.nixlore.dev>
In-Reply-To: <395037@nixpkgs.nixlore.dev>
References: <395037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395037/commits/1dda6c1752018ab83b9bad1b3c784efbb0fe9354
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/eigenpy/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/eigenpy/default.nix b/pkgs/development/python-modules/eigenpy/default.nix
index 2bbf0264e321..8797618041c4 100644
--- a/pkgs/development/python-modules/eigenpy/default.nix
+++ b/pkgs/development/python-modules/eigenpy/default.nix
@@ -31,6 +31,7 @@ buildPythonPackage rec {
 
   cmakeFlags = [
     "-DINSTALL_DOCUMENTATION=ON"
+    "-DBUILD_TESTING=ON"
     "-DBUILD_TESTING_SCIPY=ON"
   ];
 
@@ -50,6 +51,8 @@ buildPythonPackage rec {
     numpy
   ];
 
+  preInstallCheck = "make test";
+
   pythonImportsCheck = [ "eigenpy" ];
 
   meta = with lib; {
