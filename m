From: "deng232" <deng232@purdue.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/29] fix typo
Date: Sat, 14 Jun 2025 02:01:03 +0000
Message-ID: <416571.patch.195fe41efb12@nixpkgs.nixlore.dev>
In-Reply-To: <416571@nixpkgs.nixlore.dev>
References: <416571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416571/commits/195fe41efb1251c496e50cb7fecf8525b5ede3a6
X-GitHub-Login: deng232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/proxy-ns.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/proxy-ns.nix b/nixos/modules/services/networking/proxy-ns.nix
index 7017ba881f7f..8dd9c27b827f 100644
--- a/nixos/modules/services/networking/proxy-ns.nix
+++ b/nixos/modules/services/networking/proxy-ns.nix
@@ -28,7 +28,7 @@ in
   };
   config = lib.mkIf cfg.enable {
     environment.systemPackages = [cfg.package];
-    security.wrapper.proxy-ns = {
+    security.wrappers.proxy-ns = {
       source = "${cfg.package}/bin/proxy-ns";
       capabilities = "cap_net_bind_service,cap_fowner,cap_chown,cap_sys_chroot,cap_sys_admin,cap_net_admin=ep";
     };
