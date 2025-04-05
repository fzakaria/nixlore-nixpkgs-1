From: "Anna Aurora" <anna@annaaurora.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rectangle-packer: 2.0.2 -> 2.0.4
Date: Sat, 05 Apr 2025 11:38:54 +0000
Message-ID: <396304.patch.8e2340b11a63@nixpkgs.nixlore.dev>
In-Reply-To: <396304@nixpkgs.nixlore.dev>
References: <396304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396304/commits/8e2340b11a63ab76e7019eee6981497407f2be2f
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rectangle-packer/default.nix          | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/rectangle-packer/default.nix b/pkgs/development/python-modules/rectangle-packer/default.nix
index 53a58f1246b6..186a11a10676 100644
--- a/pkgs/development/python-modules/rectangle-packer/default.nix
+++ b/pkgs/development/python-modules/rectangle-packer/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "rectangle-packer";
-  version = "2.0.2";
+  version = "2.0.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Penlect";
     repo = "rectangle-packer";
     rev = version;
-    hash = "sha256-YsMLB9jfAC5yB8TnlY9j6ybXM2ILireOgQ8m8wYo4ts=";
+    hash = "sha256-Tm1ZkWTecmQDGsTOa1AP2GtjdxVgxklLIYSBlTSfSiY=";
   };
 
   build-system = [
@@ -24,11 +24,6 @@ buildPythonPackage rec {
     setuptools
   ];
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail 'Cython<3.0.0' 'Cython'
-  '';
-
   pythonImportsCheck = [ "rpack" ];
 
   nativeCheckInputs = [ pytestCheckHook ];
