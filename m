From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/portunus: remove superfluous explicit out
Date: Thu, 18 Jan 2024 00:01:50 +0000
Message-ID: <281654.patch.5897d4eb0dae@nixpkgs.nixlore.dev>
In-Reply-To: <281654@nixpkgs.nixlore.dev>
References: <281654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281654/commits/5897d4eb0daed4cdafad977710d9c1e8e3c10950
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Lin Jian <me@linj.tech>
---
 nixos/modules/services/misc/portunus.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/portunus.nix b/nixos/modules/services/misc/portunus.nix
index 13569a07caad..47af24f024cd 100644
--- a/nixos/modules/services/misc/portunus.nix
+++ b/nixos/modules/services/misc/portunus.nix
@@ -231,7 +231,7 @@ in
         wantedBy = [ "multi-user.target" ];
         after = [ "network.target" ];
         serviceConfig = {
-          ExecStart = "${cfg.package.out}/bin/portunus-orchestrator";
+          ExecStart = "${cfg.package}/bin/portunus-orchestrator";
           Restart = "on-failure";
         };
         environment = {
