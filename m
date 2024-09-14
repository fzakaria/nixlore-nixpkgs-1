From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/none-graphic-overlay: assert that no graphical modules are enabled
Date: Sat, 14 Sep 2024 20:05:15 +0000
Message-ID: <341909.patch.f6979157198f@nixpkgs.nixlore.dev>
In-Reply-To: <341909@nixpkgs.nixlore.dev>
References: <341909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341909/commits/f6979157198f8dd572798ed0caf9e1b4175e6d53
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/none-graphic-overlay.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/config/none-graphic-overlay.nix b/nixos/modules/config/none-graphic-overlay.nix
index 0d1d800d37c6..8e729da5e7d8 100644
--- a/nixos/modules/config/none-graphic-overlay.nix
+++ b/nixos/modules/config/none-graphic-overlay.nix
@@ -24,7 +24,14 @@
     (lib.mkRemovedOptionModule [ "environment" "noXlibs" ] "This option got renamed to environment.disableGraphicsPackages. Please make sure to properly read the description of the option if you want to continue to use it.")
   ];
 
-  config = lib.mkIf config.environment.noneGraphicOverlay {
+  config = lib.mkIf config.environment.disableGraphicsPackages {
+    assertions = [
+      {
+        assertion = !config.services.graphical-desktop.enable && !config.services.xserver.enable;
+        message = "environment.disableGraphicsPackages requires that no graphical desktop is being used! Please unset this option.";
+      }
+    ];
+
     programs.ssh.setXAuthLocation = false;
     security.pam.services.su.forwardXAuth = lib.mkForce false;
 
