From: "Preston Hunt" <me@prestonhunt.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/xss-lock: restart if xss-lock exits
Date: Fri, 05 Apr 2024 18:51:05 +0000
Message-ID: <301904.patch.c793e5509278@nixpkgs.nixlore.dev>
In-Reply-To: <301904@nixpkgs.nixlore.dev>
References: <301904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301904/commits/c793e5509278f29a38dd537f148da0348ae95315
X-GitHub-Login: presto8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/xss-lock.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/programs/xss-lock.nix b/nixos/modules/programs/xss-lock.nix
index 87b3957ab834..2ff45de93b6d 100644
--- a/nixos/modules/programs/xss-lock.nix
+++ b/nixos/modules/programs/xss-lock.nix
@@ -40,6 +40,7 @@ in
             "--"
             cfg.lockerCommand
         ]);
+      serviceConfig.Restart = "always";
     };
   };
 }
