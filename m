From: "LDprg" <lukas_4dr@gmx.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/preload: fix log permission
Date: Sat, 02 Dec 2023 22:58:53 +0000
Message-ID: <271776.patch.475b0736bd5a@nixpkgs.nixlore.dev>
In-Reply-To: <271776@nixpkgs.nixlore.dev>
References: <271776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271776/commits/475b0736bd5a1e4d553debfbe514f1ad219214e8
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6f33e6e4ab2e47124e8c1160c574f9c60c40a523)
---
 nixos/modules/services/misc/preload.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/preload.nix b/nixos/modules/services/misc/preload.nix
index 19b2531087dd..d26e2c3d383e 100644
--- a/nixos/modules/services/misc/preload.nix
+++ b/nixos/modules/services/misc/preload.nix
@@ -19,7 +19,7 @@ in {
 
       serviceConfig = {
         EnvironmentFile = "${cfg.package}/etc/conf.d/preload";
-        ExecStart = "${getExe cfg.package} --foreground $PRELOAD_OPTS";
+        ExecStart = "${getExe cfg.package} -l '' --foreground $PRELOAD_OPTS";
         Type = "simple";
         # Only preload data during CPU idle time
         IOSchedulingClass = 3;
