From: "Nikita Pedorich" <pedorich.n@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/podman: add systemd to extraPackages
Date: Fri, 06 Dec 2024 10:56:39 +0000
Message-ID: <362372.patch.77e81fd8604b@nixpkgs.nixlore.dev>
In-Reply-To: <362372@nixpkgs.nixlore.dev>
References: <362372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362372/commits/77e81fd8604b8bddc921244d56c42ef5aa70289a
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/podman/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/virtualisation/podman/default.nix b/nixos/modules/virtualisation/podman/default.nix
index aa1d383738ad..7f299b2be94c 100644
--- a/nixos/modules/virtualisation/podman/default.nix
+++ b/nixos/modules/virtualisation/podman/default.nix
@@ -6,10 +6,10 @@ let
   inherit (lib) mkOption types;
 
   podmanPackage = pkgs.podman.override {
-    extraPackages = cfg.extraPackages
-      # setuid shadow
-      ++ [ "/run/wrappers" ]
-      ++ lib.optional (config.boot.supportedFilesystems.zfs or false) config.boot.zfs.package;
+    extraPackages = cfg.extraPackages ++ [
+        "/run/wrappers" # setuid shadow
+        config.systemd.package # To allow systemd-based container healthchecks
+      ] ++ lib.optional (config.boot.supportedFilesystems.zfs or false) config.boot.zfs.package;
     extraRuntimes = [ pkgs.runc ]
       ++ lib.optionals (config.virtualisation.containers.containersConf.settings.network.default_rootless_network_cmd or "" == "slirp4netns") (with pkgs; [
       slirp4netns
