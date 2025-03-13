From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] nixos/startx: fix error if generateScript == false
Date: Thu, 13 Mar 2025 03:20:15 +0000
Message-ID: <389421.patch.46a138673fbc@nixpkgs.nixlore.dev>
In-Reply-To: <389421@nixpkgs.nixlore.dev>
References: <389421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389421/commits/46a138673fbccc4e77a37dd860b22919530bad5e
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/display-managers/startx.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/x11/display-managers/startx.nix b/nixos/modules/services/x11/display-managers/startx.nix
index b388224398fd..2cc574e1687b 100644
--- a/nixos/modules/services/x11/display-managers/startx.nix
+++ b/nixos/modules/services/x11/display-managers/startx.nix
@@ -82,8 +82,8 @@ in
     '';
 
     # Add a sane system-wide xinitrc script
-    environment.etc."X11/xinit/xinitrc".source = lib.mkIf cfg.generateScript (
-      pkgs.writeShellScript "xinitrc" ''
+    environment.etc."X11/xinit/xinitrc" = lib.mkIf cfg.generateScript {
+      source = pkgs.writeShellScript "xinitrc" ''
         ${cfg.extraCommands}
 
         # start user services
@@ -97,8 +97,8 @@ in
         # stop services and all subprocesses
         systemctl --user stop nixos-fake-graphical-session.target
         kill 0
-      ''
-    );
+      '';
+    };
 
     environment.systemPackages = with pkgs; [ xorg.xinit ];
 
