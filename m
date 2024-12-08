From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/documentation: add `man-pages` to the environment
Date: Sun, 08 Dec 2024 07:15:15 +0000
Message-ID: <363103.patch.05c70db18a25@nixpkgs.nixlore.dev>
In-Reply-To: <363103@nixpkgs.nixlore.dev>
References: <363103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363103/commits/05c70db18a25bee93d47298030ed187f531fcb51
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 nixos/modules/misc/documentation.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
index b6ace630decc..665ba1aeb446 100644
--- a/nixos/modules/misc/documentation.nix
+++ b/nixos/modules/misc/documentation.nix
@@ -348,8 +348,11 @@ in
     # The actual implementation for this lives in man-db.nix or mandoc.nix,
     # depending on which backend is active.
     (mkIf cfg.man.enable {
-      environment.pathsToLink = [ "/share/man" ];
-      environment.extraOutputsToInstall = [ "man" ] ++ optional cfg.dev.enable "devman";
+      environment = {
+        extraOutputsToInstall = [ "man" ] ++ optional cfg.dev.enable "devman";
+        pathsToLink = [ "/share/man" ];
+        systemPackages = [ pkgs.man-pages ];
+      };
     })
 
     (mkIf cfg.info.enable {
