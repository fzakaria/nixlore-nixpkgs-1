From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python313Packages.gradio: 5.20.0 -> 5.22.0
Date: Mon, 24 Mar 2025 00:09:56 +0000
Message-ID: <392559.patch.8b18b14f2c63@nixpkgs.nixlore.dev>
In-Reply-To: <392559@nixpkgs.nixlore.dev>
References: <392559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392559/commits/8b18b14f2c634e3a1865b31814d6a462baab74de
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/gradio-app/gradio/releases/tag/gradio@5.22.0
---
 .../python-modules/gradio/default.nix            | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/gradio/default.nix b/pkgs/development/python-modules/gradio/default.nix
index 0184f539e946..4cbd8d065a49 100644
--- a/pkgs/development/python-modules/gradio/default.nix
+++ b/pkgs/development/python-modules/gradio/default.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   writeShellScriptBin,
   gradio,
+  nix-update-script,
 
   # build-system
   hatchling,
@@ -71,19 +72,19 @@
 
 buildPythonPackage rec {
   pname = "gradio";
-  version = "5.20.0";
+  version = "5.22.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "gradio-app";
     repo = "gradio";
     tag = "gradio@${version}";
-    hash = "sha256-gAAyhsnc1LUcAvlUC5hftsWN1kSiRWqcQ4iKGpSIL+U=";
+    hash = "sha256-pHmeS9wnhS8lAQ2lnzGXLVGKZwzHkKA0tAF2t/nDmt8=";
   };
 
   pnpmDeps = pnpm_9.fetchDeps {
     inherit pname version src;
-    hash = "sha256-y0Bdupn19gEtwatc6Q3KD7aekXDk0xrq04LaG7gxMFI=";
+    hash = "sha256-HjJxd2dzBGEE9dxWIi9dI28J7rOA6iidJmoAGDYM/Zw=";
   };
 
   pythonRelaxDeps = [
@@ -348,11 +349,20 @@ buildPythonPackage rec {
         dontCheckRuntimeDeps = true;
       });
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^gradio@(.*)"
+    ];
+  };
+
   meta = {
     homepage = "https://www.gradio.app/";
     changelog = "https://github.com/gradio-app/gradio/releases/tag/gradio@${version}";
     description = "Python library for easily interacting with trained machine learning models";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ pbsds ];
+    # unexplained timeout during preBuild
+    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64;
   };
 }
