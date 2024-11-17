From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] nixos/containerd: load after `local-fs.target` & `dbus.service`
Date: Sun, 17 Nov 2024 01:59:26 +0000
Message-ID: <356618.patch.328ebf20943c@nixpkgs.nixlore.dev>
In-Reply-To: <356618@nixpkgs.nixlore.dev>
References: <356618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356618/commits/328ebf20943c882e6727d6f99061e31f8395f864
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/containerd/containerd/commit/18e4ea9a6c5378a175e5090ca4052d0b2ff742df
---
 nixos/modules/virtualisation/containerd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/containerd.nix b/nixos/modules/virtualisation/containerd.nix
index 73fb9f3b55d2..edb22a855d54 100644
--- a/nixos/modules/virtualisation/containerd.nix
+++ b/nixos/modules/virtualisation/containerd.nix
@@ -67,7 +67,7 @@ in
     systemd.services.containerd = {
       description = "containerd - container runtime";
       wantedBy = [ "multi-user.target" ];
-      after = [ "network.target" ];
+      after = [ "network.target" "local-fs.target" "dbus.service" ];
       path = with pkgs; [
         containerd
         runc
