From: "Matthieu Coudron" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] jupyter-console.mkConsole: moved to jupyterLib
Date: Tue, 02 Jan 2024 17:25:59 +0000
Message-ID: <278315.patch.cb1e1c53a279@nixpkgs.nixlore.dev>
In-Reply-To: <278315@nixpkgs.nixlore.dev>
References: <278315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278315/commits/cb1e1c53a2796f644daa37ede2e62d4cf2e49774
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... though I've let the reference accessible (for now) in
jupyter-console. I hope to remove `jupyter-console.mkConsole` in a next PR after more
discussions, possibly along with `withSingleKernel` ?
---
 pkgs/applications/editors/jupyter/console.nix | 26 +++----------------
 pkgs/applications/editors/jupyter/lib.nix     | 16 ++++++++++++
 2 files changed, 19 insertions(+), 23 deletions(-)

diff --git a/pkgs/applications/editors/jupyter/console.nix b/pkgs/applications/editors/jupyter/console.nix
index 06bc82a1780b..9b358d3f83eb 100644
--- a/pkgs/applications/editors/jupyter/console.nix
+++ b/pkgs/applications/editors/jupyter/console.nix
@@ -1,36 +1,16 @@
 { python3
 , jupyter-kernel
+, jupyterLib
 , lib
 }:
-
-let
-  mkConsole = {
-    definitions ? jupyter-kernel.default
-    , kernel ? null
-  }:
-    (python3.buildEnv.override {
-      extraLibs = [ python3.pkgs.jupyter-console ];
-      makeWrapperArgs = [
-        "--set JUPYTER_PATH ${jupyter-kernel.create { inherit definitions; }}"
-      ] ++ lib.optionals (kernel != null) [
-        "--add-flags --kernel"
-        "--add-flags ${kernel}"
-      ];
-    }).overrideAttrs (oldAttrs: {
-      # To facilitate running nix run .#jupyter-console
-      meta = oldAttrs.meta // { mainProgram = "jupyter-console"; };
-    });
-
-in
-
 {
   # Build a console derivation with an arbitrary set of definitions, and an optional kernel to use.
   # If the kernel argument is not supplied, Jupyter console will pick a kernel to run from the ones
   # available on the system.
-  inherit mkConsole;
+  inherit (jupyterLib) mkConsole;
 
   # An ergonomic way to start a console with a single kernel.
-  withSingleKernel = definition: mkConsole {
+  withSingleKernel = definition: jupyterLib.mkConsole {
     definitions = lib.listToAttrs [(lib.nameValuePair definition.language definition)];
     kernel = definition.language;
   };
diff --git a/pkgs/applications/editors/jupyter/lib.nix b/pkgs/applications/editors/jupyter/lib.nix
index 1388ab90301d..aa36dcf13179 100644
--- a/pkgs/applications/editors/jupyter/lib.nix
+++ b/pkgs/applications/editors/jupyter/lib.nix
@@ -61,5 +61,21 @@
       logo64 = "${env}/${env.sitePackages}/ipykernel/resources/logo-64x64.png";
     };
 
+  mkConsole = {
+    definitions ? jupyter-kernel.default
+    , kernel ? null
+  }:
+    (python3.buildEnv.override {
+      extraLibs = [ python3.pkgs.jupyter-console ];
+      makeWrapperArgs = [
+        "--set JUPYTER_PATH ${jupyter-kernel.create { inherit definitions; }}"
+      ] ++ lib.optionals (kernel != null) [
+        "--add-flags --kernel"
+        "--add-flags ${kernel}"
+      ];
+    }).overrideAttrs (oldAttrs: {
+      # To facilitate running nix run .#jupyter-console
+      meta = oldAttrs.meta // { mainProgram = "jupyter-console"; };
+    });
 
 }
