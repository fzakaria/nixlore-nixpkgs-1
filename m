From: "melvyn" <melvyn2@dnsense.pub>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/seafile: fix systemd option capitalization for RandomizedDelaySec
Date: Sun, 08 Dec 2024 18:34:57 +0000
Message-ID: <363324.patch.c154fd1c816a@nixpkgs.nixlore.dev>
In-Reply-To: <363324@nixpkgs.nixlore.dev>
References: <363324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363324/commits/c154fd1c816a4b448e622013219850046fdda748
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
