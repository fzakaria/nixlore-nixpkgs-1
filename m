From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pybugz: refactor
Date: Mon, 30 Dec 2024 16:15:57 +0000
Message-ID: <369439.patch.5e540e33f035@nixpkgs.nixlore.dev>
In-Reply-To: <369439@nixpkgs.nixlore.dev>
References: <369439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369439/commits/5e540e33f035bdd700a1a768c099df2c880c86b8
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pybugz/package.nix | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/py/pybugz/package.nix b/pkgs/by-name/py/pybugz/package.nix
index 20b23147e2dc..e7d4170797a8 100644
--- a/pkgs/by-name/py/pybugz/package.nix
+++ b/pkgs/by-name/py/pybugz/package.nix
@@ -4,24 +4,30 @@
   python3Packages,
 }:
 
-python3Packages.buildPythonApplication {
-  pname = "bugz-0.9.3";
+python3Packages.buildPythonApplication rec {
+  pname = "pybugz";
   version = "0.13";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "williamh";
     repo = "pybugz";
-    rev = "0.13";
-    sha256 = "1nw07q7r078dp82rcrhvvnhmnaqjx6f8a6cdjgrsiy6fryrx9dwz";
+    tag = version;
+    hash = "sha256-n7fUs8/O+Kjzk40ZhZzpEitbod0bZpYFug0dkA8+gNs=";
   };
 
+  build-system = [ python3Packages.setuptools ];
+
+  pythonImportsCheck = [ "bugz" ];
+
+  # no tests
   doCheck = false;
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/williamh/pybugz";
     description = "Command line interface for Bugzilla";
     mainProgram = "bugz";
-    license = licenses.gpl2;
+    license = lib.licenses.gpl2Plus;
     maintainers = [ ];
   };
 }
