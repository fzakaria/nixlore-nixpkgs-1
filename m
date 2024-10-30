From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/toplevel: Refactor: extract let binding topLevelName
Date: Wed, 30 Oct 2024 13:42:25 +0000
Message-ID: <352374.patch.9de4375d79b5@nixpkgs.nixlore.dev>
In-Reply-To: <352374@nixpkgs.nixlore.dev>
References: <352374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352374/commits/9de4375d79b578f4a1fa28fd01fc0f3150bb9573
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/activation/top-level.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index 4ac7bda0cc2f..390a756cb2d3 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -46,13 +46,15 @@ let
       ${config.system.extraSystemBuilderCmds}
     '';
 
+  topLevelName = "nixos-system-${config.system.name}-${config.system.nixos.label}";
+
   # Putting it all together.  This builds a store path containing
   # symlinks to the various parts of the built configuration (the
   # kernel, systemd units, init scripts, etc.) as well as a script
   # `bin/apply` that activates the configuration and
   # makes it bootable. See `activatable-system.nix` and `switchable-system.nix`.
   baseSystem = pkgs.stdenvNoCC.mkDerivation ({
-    name = "nixos-system-${config.system.name}-${config.system.nixos.label}";
+    name = topLevelName;
     preferLocalBuild = true;
     allowSubstitutes = false;
     passAsFile = [ "extraDependencies" ];
