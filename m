From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.snakeviz: modernize, add pbsds as maintainer
Date: Fri, 24 Jan 2025 15:35:54 +0000
Message-ID: <376422.patch.7e51174be117@nixpkgs.nixlore.dev>
In-Reply-To: <376422@nixpkgs.nixlore.dev>
References: <376422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376422/commits/7e51174be1178162826a12a6d255f5effd813544
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/snakeviz/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/snakeviz/default.nix b/pkgs/development/python-modules/snakeviz/default.nix
index 4c9310e7c97d..4dd1ad6f7e3d 100644
--- a/pkgs/development/python-modules/snakeviz/default.nix
+++ b/pkgs/development/python-modules/snakeviz/default.nix
@@ -13,13 +13,13 @@
 buildPythonPackage rec {
   pname = "snakeviz";
   version = "2.2.2";
-  format = "pyproject";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "jiffyclub";
-    repo = pname;
+    repo = "snakeviz";
     tag = "v${version}";
     hash = "sha256-s/OATRnkooucRkLer5A66X9xDEA7aKNo+c10m1N7Guw=";
   };
@@ -40,6 +40,8 @@ buildPythonPackage rec {
 
   preCheck = ''
     export PATH="$PATH:$out/bin";
+    export HOME="$PWD/.home"
+    mkdir -p "$HOME"
   '';
 
   meta = with lib; {
@@ -48,6 +50,9 @@ buildPythonPackage rec {
     homepage = "https://jiffyclub.github.io/snakeviz";
     changelog = "https://github.com/jiffyclub/snakeviz/blob/v${version}/CHANGES.rst";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ nixy ];
+    maintainers = with maintainers; [
+      nixy
+      pbsds
+    ];
   };
 }
