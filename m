From: "PassiveLemon" <lemonl3mn@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cron: fix shellcheck findings with enableStrictShellChecks enabled
Date: Mon, 30 Dec 2024 22:46:23 +0000
Message-ID: <369512.patch.62556dea0829@nixpkgs.nixlore.dev>
In-Reply-To: <369512@nixpkgs.nixlore.dev>
References: <369512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369512/commits/62556dea0829e28b802f79b54ef97825d3e3e708
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/scheduling/cron.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/scheduling/cron.nix b/nixos/modules/services/scheduling/cron.nix
index 447d07b4baf4..523c4989a38b 100644
--- a/nixos/modules/services/scheduling/cron.nix
+++ b/nixos/modules/services/scheduling/cron.nix
@@ -125,7 +125,7 @@ in
         wantedBy = [ "multi-user.target" ];
 
         preStart = ''
-          mkdir -m 710 -p /var/cron
+          mkdir -m 710 /var/cron || true
 
           # By default, allow all users to create a crontab.  This
           # is denoted by the existence of an empty cron.deny file.
