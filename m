From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_python3Packages.pynput:_1.7.6_=E2=86=92_1.7.7?=
Date: Fri, 05 Jul 2024 19:14:53 +0000
Message-ID: <324879.patch.0b7ca90aa9f8@nixpkgs.nixlore.dev>
In-Reply-To: <324879@nixpkgs.nixlore.dev>
References: <324879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324879/commits/0b7ca90aa9f8aef4c12261d10869396df20fde50
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pynput/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pynput/default.nix b/pkgs/development/python-modules/pynput/default.nix
index 56a06a1bd47d..5f7ee6f9d481 100644
--- a/pkgs/development/python-modules/pynput/default.nix
+++ b/pkgs/development/python-modules/pynput/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage rec {
   pname = "pynput";
-  version = "1.7.6";
-  format = "pyproject";
+  version = "1.7.7";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "moses-palmer";
     repo = "pynput";
     rev = "refs/tags/v${version}";
-    hash = "sha256-gRq4LS9NvPL98N0Jk09Z0GfoHS09o3zM284BEWS+NW4=";
+    hash = "sha256-6PwfFU1f/osEamSX9kxpOl2wDnrQk5qq1kHi2BgSHes=";
   };
   passthru.updateScript = gitUpdater {
     rev-prefix = "v";
@@ -37,7 +37,8 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace setup.py \
-      --replace "'sphinx >=1.3.1'" ""
+      --replace-fail "'sphinx >=1.3.1'," "" \
+      --replace-fail "'twine >=4.0']" "]"
   '';
 
   nativeBuildInputs = [
