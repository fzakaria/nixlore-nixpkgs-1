From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] python312Packages.pybibget: use standard formatting
Date: Tue, 08 Jul 2025 12:41:58 +0000
Message-ID: <423464.patch.640593d0e563@nixpkgs.nixlore.dev>
In-Reply-To: <423464@nixpkgs.nixlore.dev>
References: <423464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423464/commits/640593d0e5634eb505226f8a476c871348170947
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pybibget/package.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/py/pybibget/package.nix b/pkgs/by-name/py/pybibget/package.nix
index 4aad76fdc760..af7b3d2515f5 100644
--- a/pkgs/by-name/py/pybibget/package.nix
+++ b/pkgs/by-name/py/pybibget/package.nix
@@ -4,20 +4,16 @@
   fetchPypi,
 }:
 
-let
+python3.pkgs.buildPythonApplication rec {
   pname = "pybibget";
   version = "0.1.0";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-M6CIctTOVn7kIPmsoHQmYl2wQaUzfel7ryw/3ebQitg=";
   };
 
-in
-python3.pkgs.buildPythonApplication {
-  inherit pname version src;
-  pyproject = true;
-
   propagatedBuildInputs = with python3.pkgs; [
     lxml
     httpx
