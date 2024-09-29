From: =?utf-8?q?Andreas_Sk=C3=B8nberg?= <andreas.skonberg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add SIGINT kill signal to bazarr service
Date: Sun, 29 Sep 2024 17:06:38 +0000
Message-ID: <345330.patch.4289ffd1041b@nixpkgs.nixlore.dev>
In-Reply-To: <345330@nixpkgs.nixlore.dev>
References: <345330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345330/commits/4289ffd1041b3d7d41cf8c19efbb22f413360176
X-GitHub-Login: 23andreas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/bazarr.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/bazarr.nix b/nixos/modules/services/misc/bazarr.nix
index e81b5d2b736e..210f5c252749 100644
--- a/nixos/modules/services/misc/bazarr.nix
+++ b/nixos/modules/services/misc/bazarr.nix
@@ -51,6 +51,7 @@ in
             --port ${toString cfg.listenPort} \
             --no-update True
         '';
+        KillSignal = "SIGINT";
         Restart = "on-failure";
       };
     };
