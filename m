From: "octodi" <127038896+octodi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] Update nixos/modules/programs/nist-feed.nix
Date: Mon, 29 Jan 2024 17:54:30 +0000
Message-ID: <284812.patch.401d32c91838@nixpkgs.nixlore.dev>
In-Reply-To: <284812@nixpkgs.nixlore.dev>
References: <284812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284812/commits/401d32c918382ce3f94f4f62e5c1bce3618263bc
X-GitHub-Login: octodi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: h7x4 <h7x4@nani.wtf>
---
 nixos/modules/programs/nist-feed.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/nist-feed.nix b/nixos/modules/programs/nist-feed.nix
index 28de9bc9995c..e4fbf8f7012c 100644
--- a/nixos/modules/programs/nist-feed.nix
+++ b/nixos/modules/programs/nist-feed.nix
@@ -35,7 +35,7 @@ in
         description = "A notification daemon for CVEs";
         serviceConfig = {
           Type = "oneshot";
-          ExecStart = "${cfg.package}/bin/nist-feed ${cfg.extraArgs}";
+          ExecStart = "${cfg.package}/bin/nist-feed ${escapeShellArgs cfg.extraArgs}";
         };
     };
 
