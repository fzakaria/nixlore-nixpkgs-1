From: "Johannes Kirschbauer" <hsjobeki+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Apply suggestions from @infinisil
Date: Tue, 12 Mar 2024 10:51:43 +0000
Message-ID: <295279.patch.be97797ef2f0@nixpkgs.nixlore.dev>
In-Reply-To: <295279@nixpkgs.nixlore.dev>
References: <295279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295279/commits/be97797ef2f094977fc7b40da681630db7a7595d
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Silvan Mosberger <github@infinisil.com>
---
 nixos/lib/make-options-doc/default.nix | 21 +++++++++------------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
index 5ad25ff77cca..0d5c81e79f89 100644
--- a/nixos/lib/make-options-doc/default.nix
+++ b/nixos/lib/make-options-doc/default.nix
@@ -11,7 +11,7 @@
 
   ## optionsJSON
 
-  JSON format suitable for further automated processing.
+  All options in a JSON format suitable for further automated processing.
 
   `example.json`
   ```json
@@ -61,22 +61,18 @@
 
   ## optionsNix
 
-  - Raw options as Nix attribute set, with the same schema as `optionsJSON`.
+  All options as a Nix attribute set value, with the same schema as `optionsJSON`.
 
   # Example
 
-  A minimal usage example requires evaluating the included modules.
 
   ## Example: NixOS configuration
 
-  > Note:
-  >
-  > `/nixos/lib/eval-config.nix` takes care to evaluate a NixOS-configuration.
-
   ```nix
   let
+    # Evaluate a NixOS configuration
     eval = import (pkgs.path + "/nixos/lib/eval-config.nix") {
-      # Overriden explizitly here, this would include all modules from NixOS otherwise.
+      # Overriden explicitly here, this would include all modules from NixOS otherwise.
       # See: docs of eval-config.nix for more details
       baseModules = [];
       modules = [
@@ -89,15 +85,16 @@
     }
   ```
 
-  ## Example: Nix modules
+  ## Example: non-NixOS modules
 
-  Nix modules don't always represent a NixOS configuration.
-  In that case you can use `lib.evalModules` to evaluate the modules.
+  `lib.evalModules` can also be used to evaluate non-NixOS modules.
 
   ```nix
   let
     eval = lib.evalModules {
-      modules = [];
+      modules = [
+        ./module.nix
+      ];
     };
   in
     pkgs.nixosOptionsDoc {
