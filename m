From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/34] cuda-modules/cuda/overrides: add TODOs for @connorbaker
Date: Wed, 10 Jan 2024 02:36:47 +0000
Message-ID: <279952.patch.40aab07fb59e@nixpkgs.nixlore.dev>
In-Reply-To: <279952@nixpkgs.nixlore.dev>
References: <279952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279952/commits/40aab07fb59ec88c396eb4959b1bc92fec1b3d69
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/cuda-modules/cuda/overrides.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/cuda-modules/cuda/overrides.nix b/pkgs/development/cuda-modules/cuda/overrides.nix
index 59d4639587ca..f8c96a538be1 100644
--- a/pkgs/development/cuda-modules/cuda/overrides.nix
+++ b/pkgs/development/cuda-modules/cuda/overrides.nix
@@ -185,6 +185,8 @@ filterAndCreateOverrides {
     cuda_nvcc.overrideAttrs (
       prevAttrs: {
         # Remove once cuda-find-redist-features has a special case for libcuda
+        # TODO(@connorbaker): The order of build outputs matters as we traverse them when creating split outputs.
+        # The `lib` output cannot come after `static` as it moves all the static libraries back to the `lib` output.
         outputs =
           prevAttrs.outputs
           ++ lib.lists.optionals (!(builtins.elem "lib" prevAttrs.outputs)) [ "lib" ];
@@ -204,6 +206,7 @@ filterAndCreateOverrides {
 
         nativeBuildInputs = prevAttrs.nativeBuildInputs ++ [ backendStdenv.cc ];
 
+        # TODO(@connorbaker): We should specify the spliced version of backendStdenv and cuda_cudart to use here.
         postPatch =
           (prevAttrs.postPatch or "")
           + ''
