From: "Toast" <39011842+toast003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] nixos/handheld-daemon: add correct ui package to service path
Date: Thu, 18 Apr 2024 10:40:39 +0000
Message-ID: <305027.patch.ac8bb4e8ba11@nixpkgs.nixlore.dev>
In-Reply-To: <305027@nixpkgs.nixlore.dev>
References: <305027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305027/commits/ac8bb4e8ba115162e7140a47b55c0264ec8d830b
X-GitHub-Login: toast003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/handheld-daemon.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/handheld-daemon.nix b/nixos/modules/services/hardware/handheld-daemon.nix
index 02684426b578..cb20682ec592 100644
--- a/nixos/modules/services/hardware/handheld-daemon.nix
+++ b/nixos/modules/services/hardware/handheld-daemon.nix
@@ -40,7 +40,7 @@ in
       restartIfChanged = true;
 
       path = mkIf cfg.ui.enable [
-        pkgs.handheld-daemon-ui
+        cfg.ui.package
         pkgs.lsof
       ];
 
