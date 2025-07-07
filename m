From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tests/chrony: graphene-hardened works without mlock
Date: Mon, 07 Jul 2025 23:47:42 +0000
Message-ID: <423342.patch.b1c964b55750@nixpkgs.nixlore.dev>
In-Reply-To: <423342@nixpkgs.nixlore.dev>
References: <423342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423342/commits/b1c964b55750ca8b86947e26226f05f1203f9e58
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix #423330. Broken by #416715.
---
 nixos/modules/services/networking/ntp/chrony.nix | 7 -------
 nixos/tests/chrony.nix                           | 2 +-
 2 files changed, 1 insertion(+), 8 deletions(-)

diff --git a/nixos/modules/services/networking/ntp/chrony.nix b/nixos/modules/services/networking/ntp/chrony.nix
index b0af0a6e6ee7..ea09cef12fb6 100644
--- a/nixos/modules/services/networking/ntp/chrony.nix
+++ b/nixos/modules/services/networking/ntp/chrony.nix
@@ -318,13 +318,6 @@ in
           Alternatively, disable this behaviour by `services.chrony.enableRTCTrimming = false;`
         '';
       }
-      {
-        assertion = !(cfg.enable && config.environment.memoryAllocator.provider == "graphene-hardened");
-        message = ''
-          Chrony doesn't work with the graphene-hardened memory allocator set by
-          `environment.memoryAllocator.provider`.
-        '';
-      }
     ];
   };
 }
diff --git a/nixos/tests/chrony.nix b/nixos/tests/chrony.nix
index 99722d76bbbe..d34836c83cd2 100644
--- a/nixos/tests/chrony.nix
+++ b/nixos/tests/chrony.nix
@@ -8,7 +8,7 @@
     services.chrony.enable = true;
 
     specialisation.hardened.configuration = {
-      services.chrony.enableMemoryLocking = true;
+      environment.memoryAllocator.provider = "graphene-hardened";
     };
   };
 
