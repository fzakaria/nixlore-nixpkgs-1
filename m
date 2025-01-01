From: "Daniel Olsen" <daniel.olsen99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vcsi: relax python deps, run tests
Date: Wed, 01 Jan 2025 22:06:27 +0000
Message-ID: <370054.patch.cd90665c656a@nixpkgs.nixlore.dev>
In-Reply-To: <370054@nixpkgs.nixlore.dev>
References: <370054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370054/commits/cd90665c656a1c1527ee68284cac09519ab36794
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vc/vcsi/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/vc/vcsi/package.nix b/pkgs/by-name/vc/vcsi/package.nix
index 1e424382c767..823a932f08f7 100644
--- a/pkgs/by-name/vc/vcsi/package.nix
+++ b/pkgs/by-name/vc/vcsi/package.nix
@@ -20,6 +20,10 @@ python3Packages.buildPythonApplication rec {
 
   nativeBuildInputs = [ python3Packages.poetry-core ];
 
+  nativeCheckInputs = [
+    python3Packages.pytestCheckHook
+  ];
+
   propagatedBuildInputs = with python3Packages; [
     numpy
     pillow
@@ -28,7 +32,11 @@ python3Packages.buildPythonApplication rec {
     parsedatetime
   ];
 
-  doCheck = false;
+  pythonRelaxDeps = [
+    "numpy"
+    "pillow"
+  ];
+
   pythonImportsCheck = [ "vcsi" ];
 
   makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ ffmpeg ]}" ];
