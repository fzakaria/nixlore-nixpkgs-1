From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/xss-lock: remove startx warning
Date: Mon, 10 Mar 2025 19:21:32 +0000
Message-ID: <388789.patch.cbcf83854f86@nixpkgs.nixlore.dev>
In-Reply-To: <388789@nixpkgs.nixlore.dev>
References: <388789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388789/commits/cbcf83854f86a3b08280f2c0c3453575cd2b4c98
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This warning is based on a misconception: xss-lock, as most user
services, just require access to the shell environment variables,
which for `startx` have to be imported manually.
---
 nixos/modules/programs/xss-lock.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/nixos/modules/programs/xss-lock.nix b/nixos/modules/programs/xss-lock.nix
index 537bf60594e6..4aea57a1046f 100644
--- a/nixos/modules/programs/xss-lock.nix
+++ b/nixos/modules/programs/xss-lock.nix
@@ -49,10 +49,5 @@ in
       );
       serviceConfig.Restart = "always";
     };
-
-    warnings = lib.mkIf (config.services.xserver.displayManager.startx.enable) [
-      "xss-lock service only works if a displayManager is set; it doesn't work when services.xserver.displayManager.startx.enable = true"
-    ];
-
   };
 }
