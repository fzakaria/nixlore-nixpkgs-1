From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nixos/davfs2: clarify warning
Date: Mon, 08 Apr 2024 22:38:24 +0000
Message-ID: <302689.patch.caa0cbab281b@nixpkgs.nixlore.dev>
In-Reply-To: <302689@nixpkgs.nixlore.dev>
References: <302689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302689/commits/caa0cbab281b20ab081c619d3de3d2ec2023585f
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/network-filesystems/davfs2.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/network-filesystems/davfs2.nix b/nixos/modules/services/network-filesystems/davfs2.nix
index 0bba62948e53..586ee9a8dc39 100644
--- a/nixos/modules/services/network-filesystems/davfs2.nix
+++ b/nixos/modules/services/network-filesystems/davfs2.nix
@@ -87,7 +87,8 @@ in
   config = mkIf cfg.enable {
 
     warnings = lib.optional (cfg.extraConfig != "") ''
-      services.davfs2.extraConfig will be deprecated in future releases, please use the settings option now.
+      services.davfs2.extraConfig will be deprecated in future releases;
+      please use services.davfs2.settings instead.
     '';
 
     environment.systemPackages = [ pkgs.davfs2 ];
