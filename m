From: "Rutherther" <rutherther@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix QTile restart environment
Date: Thu, 28 Mar 2024 21:22:41 +0000
Message-ID: <299843.patch.c8d6fa6b9988@nixpkgs.nixlore.dev>
In-Reply-To: <299843@nixpkgs.nixlore.dev>
References: <299843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299843/commits/c8d6fa6b9988278bd6470f3a5b84367c86bdcd50
X-GitHub-Login: Rutherther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/window-managers/qtile.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/x11/window-managers/qtile.nix b/nixos/modules/services/x11/window-managers/qtile.nix
index 700ead836600..33d67053919a 100644
--- a/nixos/modules/services/x11/window-managers/qtile.nix
+++ b/nixos/modules/services/x11/window-managers/qtile.nix
@@ -57,9 +57,11 @@ in
   };
 
   config = mkIf cfg.enable {
-    services.xserver.windowManager.qtile.finalPackage = pkgs.python3.withPackages (p:
-      [ (cfg.package.unwrapped or cfg.package) ] ++ (cfg.extraPackages p)
-    );
+    services.xserver.windowManager.qtile.finalPackage = cfg.package.overridePythonAttrs(oldAttrs: {
+      propagatedBuildInputs = (oldAttrs.propagatedBuildInputs or []) ++ [
+        (cfg.extraPackages pkgs.python3Packages)
+      ];
+    });
 
     services.xserver.windowManager.session = [{
       name = "qtile";
