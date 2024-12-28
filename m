From: "asladic" <ales-github@sladic.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add args for Steam inside GameScope session
Date: Sat, 28 Dec 2024 19:34:35 +0000
Message-ID: <368905.patch.e9b2f8bfb548@nixpkgs.nixlore.dev>
In-Reply-To: <368905@nixpkgs.nixlore.dev>
References: <368905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368905/commits/e9b2f8bfb548504eaa95fb771debd35eb795026c
X-GitHub-Login: asladic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/steam.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
index dab8425721c5..e30d257e05ba 100644
--- a/nixos/modules/programs/steam.nix
+++ b/nixos/modules/programs/steam.nix
@@ -11,7 +11,7 @@ let
   in
     pkgs.writeShellScriptBin "steam-gamescope" ''
       ${builtins.concatStringsSep "\n" exports}
-      gamescope --steam ${builtins.toString cfg.gamescopeSession.args} -- steam -tenfoot -pipewire-dmabuf
+      gamescope --steam ${builtins.toString cfg.gamescopeSession.args} -- steam -tenfoot -pipewire-dmabuf ${builtins.toString cfg.gamescopeSession.steam.args}
     '';
 
   gamescopeSessionFile =
@@ -153,6 +153,16 @@ in {
             '';
           };
 
+          steam = {
+            args = lib.mkOption {
+              type = lib.types.listOf lib.types.str;
+              default = [ ];
+              description = ''
+                Arguments to be passed to Steam for the GameScope session.
+              '';
+            };
+          };
+
           env = lib.mkOption {
             type = lib.types.attrsOf lib.types.str;
             default = { };
