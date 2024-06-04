From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/ydotool: De-duplicate mentions of runtime directory
Date: Tue, 04 Jun 2024 08:08:57 +0000
Message-ID: <317138.patch.7203cf8e3de9@nixpkgs.nixlore.dev>
In-Reply-To: <317138@nixpkgs.nixlore.dev>
References: <317138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317138/commits/7203cf8e3de95c683ac7b021e85414ce2f9c6611
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/ydotool.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/programs/ydotool.nix b/nixos/modules/programs/ydotool.nix
index f639e9283de4..2abf3ec96e09 100644
--- a/nixos/modules/programs/ydotool.nix
+++ b/nixos/modules/programs/ydotool.nix
@@ -19,7 +19,9 @@ in
     '';
   };
 
-  config = lib.mkIf cfg.enable {
+  config = let
+    runtimeDirectory = "ydotoold";
+  in lib.mkIf cfg.enable {
     users.groups.ydotool = { };
 
     systemd.services.ydotoold = {
@@ -28,9 +30,9 @@ in
       partOf = [ "multi-user.target" ];
       serviceConfig = {
         Group = "ydotool";
-        RuntimeDirectory = "ydotoold";
+        RuntimeDirectory = runtimeDirectory;
         RuntimeDirectoryMode = "0750";
-        ExecStart = "${lib.getExe' pkgs.ydotool "ydotoold"} --socket-path=/run/ydotoold/socket --socket-perm=0660";
+        ExecStart = "${lib.getExe' pkgs.ydotool "ydotoold"} --socket-path=${config.environment.variables.YDOTOOL_SOCKET} --socket-perm=0660";
 
         # hardening
 
@@ -76,7 +78,7 @@ in
     };
 
     environment.variables = {
-      YDOTOOL_SOCKET = "/run/ydotoold/socket";
+      YDOTOOL_SOCKET = "/run/${runtimeDirectory}/socket";
     };
     environment.systemPackages = with pkgs; [ ydotool ];
   };
