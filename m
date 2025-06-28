From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_mapproxy:_4.1.2_=E2=86=92_5.0.0?=
Date: Sat, 28 Jun 2025 21:08:32 +0000
Message-ID: <420854.patch.771770ca5b79@nixpkgs.nixlore.dev>
In-Reply-To: <420854@nixpkgs.nixlore.dev>
References: <420854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420854/commits/771770ca5b790056731846034caeae66dc977a49
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mapproxy/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ma/mapproxy/package.nix b/pkgs/by-name/ma/mapproxy/package.nix
index cc47c38df0ab..e6575e811d33 100644
--- a/pkgs/by-name/ma/mapproxy/package.nix
+++ b/pkgs/by-name/ma/mapproxy/package.nix
@@ -7,7 +7,7 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "mapproxy";
-  version = "4.1.2";
+  version = "5.0.0";
   format = "setuptools";
   disabled = python3Packages.pythonOlder "3.8";
 
@@ -15,16 +15,15 @@ python3Packages.buildPythonApplication rec {
     owner = "mapproxy";
     repo = "mapproxy";
     tag = version;
-    hash = "sha256-sh0kViv1Ax/2YPL2ON+X03d5Moa2oPWhb4Rp6Ni5AAY=";
+    hash = "sha256-+L9ZTgWh4E5cUGeP0rTclDbnqIzc/DlHvIXR+kDcjm8=";
   };
 
   prePatch = ''
-    substituteInPlace mapproxy/util/ext/serving.py --replace "args = [sys.executable] + sys.argv" "args = sys.argv"
+    substituteInPlace mapproxy/util/ext/serving.py --replace-warn "args = [sys.executable] + sys.argv" "args = sys.argv"
   '';
 
   dependencies = with python3Packages; [
     boto3 # needed for caches service
-    future
     jsonschema
     pillow
     pyyaml
