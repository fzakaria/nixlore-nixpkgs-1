From: "Graham Bennett" <graham@grahambennett.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] [wip] triton-bin: fix build
Date: Sun, 27 Oct 2024 11:23:51 +0000
Message-ID: <351627.patch.5b6f6282c8cc@nixpkgs.nixlore.dev>
In-Reply-To: <351627@nixpkgs.nixlore.dev>
References: <351627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351627/commits/5b6f6282c8ccb4c280faf6c69c311ebfc74e1162
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/triton/bin.nix | 25 ++-----------------
 1 file changed, 2 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/python-modules/triton/bin.nix b/pkgs/development/python-modules/triton/bin.nix
index 98c8da68a4d1..b6c3fca66fdd 100644
--- a/pkgs/development/python-modules/triton/bin.nix
+++ b/pkgs/development/python-modules/triton/bin.nix
@@ -51,29 +51,8 @@ buildPythonPackage rec {
   # If this breaks, consider replacing with "${cuda_nvcc}/bin/ptxas"
   postFixup =
     ''
-      chmod +x "$out/${python.sitePackages}/triton/third_party/cuda/bin/ptxas"
-    ''
-    + (
-      let
-        # Bash was getting weird without linting,
-        # but basically upstream contains [cc, ..., "-lcuda", ...]
-        # and we replace it with [..., "-lcuda", "-L/run/opengl-driver/lib", "-L$stubs", ...]
-        old = [ "-lcuda" ];
-        new = [
-          "-lcuda"
-          "-L${addDriverRunpath.driverLink}"
-          "-L${cudaPackages.cuda_cudart}/lib/stubs/"
-        ];
-
-        quote = x: ''"${x}"'';
-        oldStr = lib.concatMapStringsSep ", " quote old;
-        newStr = lib.concatMapStringsSep ", " quote new;
-      in
-      ''
-        substituteInPlace $out/${python.sitePackages}/triton/common/build.py \
-          --replace '${oldStr}' '${newStr}'
-      ''
-    );
+      chmod +x "$out/${python.sitePackages}/triton/backends/nvidia/bin/ptxas"
+    '';
 
   meta = with lib; {
     description = "Language and compiler for custom Deep Learning operations";
