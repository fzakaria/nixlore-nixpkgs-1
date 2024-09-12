From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/lib/testing: enable stc by default for installBootLoader VMs
Date: Thu, 12 Sep 2024 04:12:57 +0000
Message-ID: <341288.patch.2bc5aac96086@nixpkgs.nixlore.dev>
In-Reply-To: <341288@nixpkgs.nixlore.dev>
References: <341288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341288/commits/2bc5aac96086bd960c4c2a106b99e37bb9f0a6b3
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/testing/nixos-test-base.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/lib/testing/nixos-test-base.nix b/nixos/lib/testing/nixos-test-base.nix
index 65fe15c6162e..c8b15a0ecce4 100644
--- a/nixos/lib/testing/nixos-test-base.nix
+++ b/nixos/lib/testing/nixos-test-base.nix
@@ -23,10 +23,10 @@ in
       };
     }
     ({ config, ... }: {
-      # Don't pull in switch-to-configuration by default, except when specialisations are involved.
+      # Don't pull in switch-to-configuration by default, except when specialisations or early boot shenanigans are involved.
       # This is mostly a Hydra optimization, so we don't rebuild all the tests every time switch-to-configuration-ng changes.
       key = "no-switch-to-configuration";
-      system.switch.enable = mkDefault (config.isSpecialisation || config.specialisation != {});
+      system.switch.enable = mkDefault (config.isSpecialisation || config.specialisation != {} || config.virtualisation.installBootLoader);
     })
   ];
 }
