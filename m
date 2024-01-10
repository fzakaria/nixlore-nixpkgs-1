From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/34] cudaPackages.cuda_nvcc: lib must precede static in outputs
Date: Wed, 10 Jan 2024 02:36:52 +0000
Message-ID: <279952.patch.ddcfff03cf90@nixpkgs.nixlore.dev>
In-Reply-To: <279952@nixpkgs.nixlore.dev>
References: <279952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279952/commits/ddcfff03cf907789a00aa0c4f95eac916fce9426
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cuda-modules/cuda/overrides.nix           | 26 ++++++++++++++++---
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/cuda-modules/cuda/overrides.nix b/pkgs/development/cuda-modules/cuda/overrides.nix
index a8a2c173d3c1..2d40ccd2de9b 100644
--- a/pkgs/development/cuda-modules/cuda/overrides.nix
+++ b/pkgs/development/cuda-modules/cuda/overrides.nix
@@ -170,11 +170,29 @@ filterAndCreateOverrides {
     }:
     prevAttrs: {
       # Remove once cuda-find-redist-features has a special case for libcuda
-      # TODO(@connorbaker): The order of build outputs matters as we traverse them when creating split outputs.
-      # The `lib` output cannot come after `static` as it moves all the static libraries back to the `lib` output.
       outputs =
-        prevAttrs.outputs
-        ++ lib.lists.optionals (!(builtins.elem "lib" prevAttrs.outputs)) [ "lib" ];
+        # NOTE: The order of build outputs matters as we traverse them when creating
+        # split outputs. The `lib` output cannot come after `static` as it moves all
+        # the static libraries back to the `lib` output.
+        let
+          libOutputIsPresent = builtins.elem "lib" prevAttrs.outputs;
+          staticOutputPos = lib.lists.findFirstIndex (x: x == "static") null prevAttrs.outputs;
+          outputsBeforeStatic = lib.lists.take staticOutputPos prevAttrs.outputs;
+          outputsFromStaticAndLater = lib.lists.drop staticOutputPos prevAttrs.outputs;
+          newOutputs =
+            if libOutputIsPresent then
+              # If the lib output is present, we want to keep it in the same position
+              prevAttrs.outputs
+            else if staticOutputPos == null then
+              # If the static output is not present, location of the lib output
+              # doesn't matter and we can append it
+              prevAttrs.outputs ++ [ "lib" ]
+            else
+              # The lib output is missing and the static output is present.
+              # We need to insert the lib output before the static output.
+              outputsBeforeStatic ++ [ "lib" ] ++ outputsFromStaticAndLater;
+        in
+        newOutputs;
 
       # Patch the nvcc.profile.
       # Syntax:
