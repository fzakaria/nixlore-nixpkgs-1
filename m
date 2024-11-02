From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tools: set the enable options with mkDefault
Date: Sat, 02 Nov 2024 17:20:13 +0000
Message-ID: <353175.patch.ba3e5b02f611@nixpkgs.nixlore.dev>
In-Reply-To: <353175@nixpkgs.nixlore.dev>
References: <353175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353175/commits/ba3e5b02f6114c253bda6f54725b8fdc7914dfa2
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it easier to enable some of them again.
---
 nixos/modules/installer/tools/tools.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
index 6e3e2eb475f3..19b42c391abd 100644
--- a/nixos/modules/installer/tools/tools.nix
+++ b/nixos/modules/installer/tools/tools.nix
@@ -238,13 +238,13 @@ in
   config = lib.mkMerge [
     (lib.mkIf config.system.disableInstallerTools {
       system.tools = {
-        nixos-build-vms.enable = false;
-        nixos-enter.enable = false;
-        nixos-generate-config.enable = false;
-        nixos-install.enable = false;
-        nixos-option.enable = false;
-        nixos-rebuild.enable = false;
-        nixos-version.enable = false;
+        nixos-build-vms.enable = lib.mkDefault false;
+        nixos-enter.enable = lib.mkDefault false;
+        nixos-generate-config.enable = lib.mkDefault false;
+        nixos-install.enable = lib.mkDefault false;
+        nixos-option.enable = lib.mkDefault false;
+        nixos-rebuild.enable = lib.mkDefault false;
+        nixos-version.enable = lib.mkDefault false;
       };
     })
     {
