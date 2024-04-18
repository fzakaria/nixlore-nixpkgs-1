From: "Toast" <39011842+toast003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] nixos/handheld-daemon: replace mkIf with lib.optional
Date: Thu, 18 Apr 2024 10:40:38 +0000
Message-ID: <305027.patch.b70ac1d16444@nixpkgs.nixlore.dev>
In-Reply-To: <305027@nixpkgs.nixlore.dev>
References: <305027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305027/commits/b70ac1d16444ae765c3273acb5a3bab27cdc06c6
X-GitHub-Login: toast003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 nixos/modules/services/hardware/handheld-daemon.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/services/hardware/handheld-daemon.nix b/nixos/modules/services/hardware/handheld-daemon.nix
index d78bae5e9bc4..02684426b578 100644
--- a/nixos/modules/services/hardware/handheld-daemon.nix
+++ b/nixos/modules/services/hardware/handheld-daemon.nix
@@ -28,8 +28,7 @@ in
     services.handheld-daemon.ui.enable = mkDefault true;
     environment.systemPackages = [
       cfg.package
-      (mkIf cfg.ui.enable cfg.ui.package)
-    ];
+    ] ++ lib.optional cfg.ui.enable cfg.ui.package;
     services.udev.packages = [ cfg.package ];
     systemd.packages = [ cfg.package ];
 
