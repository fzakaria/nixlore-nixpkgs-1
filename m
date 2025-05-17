From: "Majiir Paktu" <majiir@nabaal.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/i3: enable i3lock using programs.i3lock module
Date: Sat, 17 May 2025 22:18:36 +0000
Message-ID: <408167.patch.7f7c7c482393@nixpkgs.nixlore.dev>
In-Reply-To: <408167@nixpkgs.nixlore.dev>
References: <408167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408167/commits/7f7c7c482393f20f9953957bd4a21c09394c4683
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/window-managers/i3.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/x11/window-managers/i3.nix b/nixos/modules/services/x11/window-managers/i3.nix
index 8a7504ccab3b..bfedb2349a51 100644
--- a/nixos/modules/services/x11/window-managers/i3.nix
+++ b/nixos/modules/services/x11/window-managers/i3.nix
@@ -16,7 +16,6 @@ let
   defaultPackages = [
     dmenu
     i3status
-    i3lock
   ];
 in
 
@@ -77,6 +76,7 @@ in
     environment.etc."i3/config" = mkIf (cfg.configFile != null) {
       source = cfg.configFile;
     };
+    programs.i3lock.enable = mkDefault cfg.includeDefaultPackages;
   };
 
   imports = [
@@ -95,7 +95,7 @@ in
         "i3"
         "extraPackages"
       ]
-      "Move any packages you configured here to environment.systemPackages and set services.x11.window-managers.i3.includeDefaultPackages to 'false' to disable the defaults."
+      "Move any packages you configured here to environment.systemPackages and set services.x11.window-managers.i3.includeDefaultPackages to 'false' to disable the defaults. If you configured i3lock, use programs.i3lock.enable instead."
     )
   ];
 }
