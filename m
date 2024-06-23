From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/xserver: expose xserver.displayManager.importedVariables option
Date: Sun, 23 Jun 2024 16:40:40 +0000
Message-ID: <322000.patch.560f0817fc60@nixpkgs.nixlore.dev>
In-Reply-To: <322000@nixpkgs.nixlore.dev>
References: <322000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322000/commits/560f0817fc6018a895d73d28a401d3a5cd132d38
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is useful for users trying to import variables like PATH or XDG_DATA_DIRS
into systemd user environment when starting a graphical session.
---
 nixos/modules/services/x11/display-managers/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
index 87331a6658d3..70f2c61193ff 100644
--- a/nixos/modules/services/x11/display-managers/default.nix
+++ b/nixos/modules/services/x11/display-managers/default.nix
@@ -210,10 +210,14 @@ in
 
       importedVariables = mkOption {
         type = types.listOf (types.strMatching "[a-zA-Z_][a-zA-Z0-9_]*");
-        visible = false;
         description = ''
-          Environment variables to import into the systemd user environment.
+          Environment variables to import into the systemd user environment
+          when starting a graphical session.
         '';
+        example = [
+          "PATH"
+          "XDG_DATA_DIRS"
+        ];
       };
 
     };
