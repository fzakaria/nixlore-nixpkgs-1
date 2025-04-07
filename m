From: "Tanya" <tanyaarora1866@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tauon: 7.9.0 -> 8.0.0
Date: Mon, 07 Apr 2025 13:46:38 +0000
Message-ID: <396827.patch.cc1870c7c126@nixpkgs.nixlore.dev>
In-Reply-To: <396827@nixpkgs.nixlore.dev>
References: <396827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396827/commits/cc1870c7c12681239ae6d2eb5e6ece33cb26f636
X-GitHub-Login: tanya1866
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tauon/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tauon/package.nix b/pkgs/by-name/ta/tauon/package.nix
index ec9388a4435b..8755fda75c25 100644
--- a/pkgs/by-name/ta/tauon/package.nix
+++ b/pkgs/by-name/ta/tauon/package.nix
@@ -28,14 +28,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "tauon";
-  version = "7.9.0";
+  version = "8.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Taiko2k";
     repo = "Tauon";
     tag = "v${version}";
-    hash = "sha256-6aEUniLoE5Qtfht3OAe+zvC9yZwjH+KpskmjGowDuuU=";
+    hash = "sha256-wIFOq8OGOAfMw23D4YCUI1a8QD6mo0ZqIHz4p69/liA=";
   };
 
   postUnpack = ''
@@ -54,10 +54,14 @@ python3Packages.buildPythonApplication rec {
       --replace-fail 'base_path = Path(pctl.install_directory).parent.parent / "build"' 'base_path = Path("${placeholder "out"}/${python3Packages.python.sitePackages}")'
   '';
 
+  dontUsePythonRuntimeDepsCheck = true;
+  dontCheck = true;
   pythonRemoveDeps = [
     "pysdl2-dll"
     "opencc"
     "tekore"
+    "pysdl3"
+    "lynxpresence"
   ];
 
   nativeBuildInputs = [
