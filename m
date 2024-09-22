From: "Sebastian Sellmeier" <mail@sebastian-sellmeier.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] fork: add custom nixpkgs-config for legacyPackages to avoid import/re-evaluating nixpkgs in my flake
Date: Sun, 22 Sep 2024 08:58:18 +0000
Message-ID: <343676.patch.9b46f7f21142@nixpkgs.nixlore.dev>
In-Reply-To: <343676@nixpkgs.nixlore.dev>
References: <343676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343676/commits/9b46f7f21142bdcb912961210b8ce865d7384c65
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 flake.nix | 34 +++++++++++++++++++++++++++++-----
 1 file changed, 29 insertions(+), 5 deletions(-)

diff --git a/flake.nix b/flake.nix
index bb7d0d5d4de3..58b36a3d5994 100644
--- a/flake.nix
+++ b/flake.nix
@@ -80,6 +80,10 @@
       devShells = forAllSystems (system: {
         default = import ./shell.nix { inherit system; };
       });
+      
+      overlays.default = final: prev: {
+        lib = prev.lib.extend libVersionInfoOverlay;
+      };
 
       # The "legacy" in `legacyPackages` doesn't imply that the packages exposed
       # through this attribute are "legacy" packages. Instead, `legacyPackages`
@@ -90,11 +94,31 @@
       # attribute it displays `omitted` instead of evaluating all packages,
       # which keeps `nix flake show` on Nixpkgs reasonably fast, though less
       # information rich.
-      legacyPackages = forAllSystems (system:
-        (import ./. { inherit system; }).extend (final: prev: {
-          lib = prev.lib.extend libVersionInfoOverlay;
-        })
-      );
+      legacyPackages = forAllSystems (
+        system:
+        (import ./. {
+          inherit system;
+
+          # XXX custom patch from @Ma27. This is the default config I use for my deployment
+          # (and this patch should only appear on my deployment's tracking-branch).
+          # Workaround here because there's no reasonable way to (re)configure nixpkgs without
+          # having to instantiate a second one.
+          config = {
+            allowUnfree = false;
+            allowUnfreePredicate =
+              drv:
+              builtins.elem (lib.getName drv) [
+                "1password"
+                "1password-cli"
+                "keepa"
+                "onepassword-password-manager"
+                "phpstorm"
+                "slack"
+              ];
+          };
+
+          overlays = [ self.overlays.default ];
+        }));
 
       nixosModules = {
         notDetected = ./nixos/modules/installer/scan/not-detected.nix;
