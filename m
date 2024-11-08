From: "Christian Segundo" <christian.segundo@cabify.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/amuled: refactor unit file
Date: Fri, 08 Nov 2024 15:28:59 +0000
Message-ID: <354517.patch.b0555317b402@nixpkgs.nixlore.dev>
In-Reply-To: <354517@nixpkgs.nixlore.dev>
References: <354517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354517/commits/b0555317b402af77149a248ed40a0636fc5ee464
X-GitHub-Login: someone-stole-my-name
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drop the full-deamon flag, and remove the needless forking
---
 nixos/modules/services/networking/amuled.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/modules/services/networking/amuled.nix b/nixos/modules/services/networking/amuled.nix
index 7bc9be77c89a..4e15e43753d4 100644
--- a/nixos/modules/services/networking/amuled.nix
+++ b/nixos/modules/services/networking/amuled.nix
@@ -75,14 +75,11 @@ in
       environment.HOME = cfg.dataDir;
 
       serviceConfig = {
-        Type = "forking";
         User = "${cfg.user}";
         WorkingDirectory = cfg.dataDir;
-        PIDFile = "${cfg.dataDir}/muleLock";
         ExecStart = utils.escapeSystemdExecArgs [
           (lib.getExe' cfg.package "amuled")
           "--config-dir=${config.services.amule.dataDir}"
-          "--full-daemon"
         ];
         Restart = "on-failure";
         RestartSec = "5s";
