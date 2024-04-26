From: "Yingchi Long" <i@lyc.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] [PATCH 2/] treewide: remove some unnecessary parens
Date: Fri, 26 Apr 2024 12:02:28 +0000
Message-ID: <306957.patch.d9217e165079@nixpkgs.nixlore.dev>
In-Reply-To: <306957@nixpkgs.nixlore.dev>
References: <306957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306957/commits/d9217e165079585d4a443201109badc8b5487598
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/eval-config.nix | 4 ++--
 nixos/lib/systemd-lib.nix | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/lib/eval-config.nix b/nixos/lib/eval-config.nix
index 8bab3752073f..1690ad50747a 100644
--- a/nixos/lib/eval-config.nix
+++ b/nixos/lib/eval-config.nix
@@ -91,10 +91,10 @@ let
     in
       locatedModules ++ legacyModules;
 
-  noUserModules = evalModulesMinimal ({
+  noUserModules = evalModulesMinimal {
     inherit prefix specialArgs;
     modules = baseModules ++ extraModules ++ [ pkgsModule modulesModule ];
-  });
+  };
 
   # Extra arguments that are useful for constructing a similar configuration.
   modulesModule = {
diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
index eef49f8c4ef3..da967dd99a89 100644
--- a/nixos/lib/systemd-lib.nix
+++ b/nixos/lib/systemd-lib.nix
@@ -196,12 +196,12 @@ in rec {
 
   generateUnits = { allowCollisions ? true, type, units, upstreamUnits, upstreamWants, packages ? cfg.packages, package ? cfg.package }:
     let
-      typeDir = ({
+      typeDir = {
         system = "system";
         initrd = "system";
         user = "user";
         nspawn = "nspawn";
-      }).${type};
+      }.${type};
     in pkgs.runCommand "${type}-units"
       { preferLocalBuild = true;
         allowSubstitutes = false;
