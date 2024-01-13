From: "Eike Frost" <ei@kefro.st>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/trackpoint: fix regression introduced with 9b29bc0010a9cee3236511f70f36b8ae95887f5c
Date: Sat, 13 Jan 2024 02:53:36 +0000
Message-ID: <280646.patch.385f01436756@nixpkgs.nixlore.dev>
In-Reply-To: <280646@nixpkgs.nixlore.dev>
References: <280646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280646/commits/385f0143675688bdb7913a13182ec28cbcc70c50
X-GitHub-Login: eikef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/trackpoint.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/trackpoint.nix b/nixos/modules/tasks/trackpoint.nix
index 317613b84792..b3f6f32eaa47 100644
--- a/nixos/modules/tasks/trackpoint.nix
+++ b/nixos/modules/tasks/trackpoint.nix
@@ -88,7 +88,7 @@ with lib;
         serviceConfig.Type = "oneshot";
         serviceConfig.RemainAfterExit = true;
         serviceConfig.ExecStart = ''
-          ${config.systemd.package}/bin/udevadm trigger --attr-match=name="${cfg.device}
+          ${config.systemd.package}/bin/udevadm trigger --attr-match=name="${cfg.device}"
         '';
       };
     })
