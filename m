From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] nixos/tzupdate: Remove reference to non-existing attribute
Date: Sun, 27 Apr 2025 16:45:01 +0000
Message-ID: <402315.patch.9b3ee87994d7@nixpkgs.nixlore.dev>
In-Reply-To: <402315@nixpkgs.nixlore.dev>
References: <402315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402315/commits/9b3ee87994d72d30c76a035bb69996a50e08914b
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #402016.
---
 nixos/modules/services/misc/tzupdate.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/misc/tzupdate.nix b/nixos/modules/services/misc/tzupdate.nix
index 454b47620e11..044b1dc44777 100644
--- a/nixos/modules/services/misc/tzupdate.nix
+++ b/nixos/modules/services/misc/tzupdate.nix
@@ -68,7 +68,6 @@ in
 
     systemd.timers.tzupdate = {
       enable = cfg.timer.enable;
-      interval = cfg.timer.interval;
       timerConfig = {
         OnStartupSec = "30s";
         OnCalendar = cfg.timer.interval;
