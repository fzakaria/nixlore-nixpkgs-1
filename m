From: "Melvyn" <melvyn2@dnsense.pub>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/seafile: fix systemd option capitalization for RandomizedDelaySec (#363324)
Date: Sun, 08 Dec 2024 20:51:19 +0000
Message-ID: <363366.patch.2973c9eb66f0@nixpkgs.nixlore.dev>
In-Reply-To: <363366@nixpkgs.nixlore.dev>
References: <363366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363366/commits/2973c9eb66f0b5e9f07f27dd368a8875ad848053
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e857cfa8a1941680366b9ee9e4d6b67e395f0692)
---
 nixos/modules/services/networking/seafile.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/seafile.nix b/nixos/modules/services/networking/seafile.nix
index 356bcfe04419..ca8d41492e3d 100644
--- a/nixos/modules/services/networking/seafile.nix
+++ b/nixos/modules/services/networking/seafile.nix
@@ -535,7 +535,7 @@ in
 
     systemd.timers.seaf-gc = lib.mkIf cfg.gc.enable {
       timerConfig = {
-        randomizedDelaySec = cfg.gc.randomizedDelaySec;
+        RandomizedDelaySec = cfg.gc.randomizedDelaySec;
         Persistent = cfg.gc.persistent;
       };
     };
