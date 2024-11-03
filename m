From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/22] deface: use opencv-python
Date: Sun, 03 Nov 2024 00:15:37 +0000
Message-ID: <353249.patch.e4467c1cc8be@nixpkgs.nixlore.dev>
In-Reply-To: <353249@nixpkgs.nixlore.dev>
References: <353249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353249/commits/e4467c1cc8beaca9ed2435ee85f7c004b846add3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/deface/default.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/applications/video/deface/default.nix b/pkgs/applications/video/deface/default.nix
index 054bb04aee72..5b80ed6e2528 100644
--- a/pkgs/applications/video/deface/default.nix
+++ b/pkgs/applications/video/deface/default.nix
@@ -29,7 +29,7 @@ python3.pkgs.buildPythonApplication rec {
     numpy
     onnx
     onnxruntime # Nixpkgs onnxruntime is missing CUDA support
-    opencv4
+    opencv-python
     scikit-image
     tqdm
   ];
@@ -39,11 +39,6 @@ python3.pkgs.buildPythonApplication rec {
     ''--prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ pkgs.onnxruntime ]}"''
   ];
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "opencv-python" "opencv"
-  '';
-
   pythonImportsCheck = [ "deface" "onnx" "onnxruntime" ];
 
   meta = {
