From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/ups: set env vars in the global environment
Date: Wed, 11 Sep 2024 19:15:36 +0000
Message-ID: <341235.patch.75c189db7c18@nixpkgs.nixlore.dev>
In-Reply-To: <341235@nixpkgs.nixlore.dev>
References: <341235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341235/commits/75c189db7c189d7e78928e32c8ef34020cbb4801
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows using upsdrvctl interactively, which otherwise tries to use
a missing ups.conf in the Nix store, instead of the correct
/etc/nut/ups.conf.

(cherry picked from commit 1cb392fdcd14fb7a4dbf6ad79b303aaccc682ca7)
---
 nixos/modules/services/monitoring/ups.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/monitoring/ups.nix b/nixos/modules/services/monitoring/ups.nix
index 1d2968b3b485..adc403e66360 100644
--- a/nixos/modules/services/monitoring/ups.nix
+++ b/nixos/modules/services/monitoring/ups.nix
@@ -501,7 +501,9 @@ in
       })
     ];
 
+    # For interactive use.
     environment.systemPackages = [ pkgs.nut ];
+    environment.variables = envVars;
 
     networking.firewall = mkIf cfg.openFirewall {
       allowedTCPPorts =
