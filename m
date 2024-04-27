From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] Revert "python312Packages.dulwich: refactor"
Date: Sat, 27 Apr 2024 20:11:13 +0000
Message-ID: <307295.patch.0e85a117e50c@nixpkgs.nixlore.dev>
In-Reply-To: <307295@nixpkgs.nixlore.dev>
References: <307295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307295/commits/0e85a117e50c247f13d0768667c56f3bf71faa81
X-GitHub-Login: WGUNDERWOOD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 5cef65b22d9e6434997ca5bcccf55c06c40d3f9d.
---
 pkgs/development/python-modules/dulwich/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/dulwich/default.nix b/pkgs/development/python-modules/dulwich/default.nix
index 7e7e6fe10b9d..49789421af34 100644
--- a/pkgs/development/python-modules/dulwich/default.nix
+++ b/pkgs/development/python-modules/dulwich/default.nix
@@ -20,9 +20,9 @@
 }:
 
 buildPythonPackage rec {
-  pname = "dulwich";
   version = "0.21.7";
-  pyproject = true;
+  pname = "dulwich";
+  format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
@@ -38,7 +38,7 @@ buildPythonPackage rec {
     setuptools-rust
   ];
 
-  dependencies = [
+  propagatedBuildInputs = [
     certifi
     urllib3
   ];
