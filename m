From: "Toast" <39011842+toast003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] nixos/handheld-daemon: enable ui when enabling handheld-daemon
Date: Thu, 18 Apr 2024 10:40:34 +0000
Message-ID: <305027.patch.a8cbef4271d5@nixpkgs.nixlore.dev>
In-Reply-To: <305027@nixpkgs.nixlore.dev>
References: <305027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305027/commits/a8cbef4271d515e2733f3f9a32843135e3d255a5
X-GitHub-Login: toast003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/handheld-daemon.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/hardware/handheld-daemon.nix b/nixos/modules/services/hardware/handheld-daemon.nix
index e8e283bca894..d78bae5e9bc4 100644
--- a/nixos/modules/services/hardware/handheld-daemon.nix
+++ b/nixos/modules/services/hardware/handheld-daemon.nix
@@ -25,6 +25,7 @@ in
   };
 
   config = mkIf cfg.enable {
+    services.handheld-daemon.ui.enable = mkDefault true;
     environment.systemPackages = [
       cfg.package
       (mkIf cfg.ui.enable cfg.ui.package)
