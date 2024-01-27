From: "elfahor" <elfahor@gmx.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/ombi: use lib.getExe
Date: Sat, 27 Jan 2024 18:14:13 +0000
Message-ID: <284311.patch.883d86fefaa8@nixpkgs.nixlore.dev>
In-Reply-To: <284311@nixpkgs.nixlore.dev>
References: <284311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284311/commits/883d86fefaa8833e220bb0a9ebc4a41e05c79c26
X-GitHub-Login: Elfahor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/ombi.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/ombi.nix b/nixos/modules/services/misc/ombi.nix
index b13d83438233..176ab3f1a8d9 100644
--- a/nixos/modules/services/misc/ombi.nix
+++ b/nixos/modules/services/misc/ombi.nix
@@ -67,7 +67,7 @@ in {
         Type = "simple";
         User = cfg.user;
         Group = cfg.group;
-        ExecStart = "${pkgs.ombi}/bin/Ombi --storage '${cfg.dataDir}' --host 'http://*:${toString cfg.port}' --baseurl ${cfg.baseUrl}";
+        ExecStart = "${lib.getExe pkgs.ombi} --storage '${cfg.dataDir}' --host 'http://*:${toString cfg.port}' --baseurl ${cfg.baseUrl}";
         Restart = "on-failure";
       };
     };
