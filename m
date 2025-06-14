From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/chrony: not compatible with graphene-hardened anymore
Date: Sat, 14 Jun 2025 15:02:22 +0000
Message-ID: <416715.patch.b333d6071066@nixpkgs.nixlore.dev>
In-Reply-To: <416715@nixpkgs.nixlore.dev>
References: <416715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416715/commits/b333d6071066871c98839e5217998804a5743c6f
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version 4.7 introduced the incompatibility, see #416005.
---
 nixos/modules/services/networking/ntp/chrony.nix | 7 +++++++
 nixos/tests/chrony.nix                           | 1 -
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/ntp/chrony.nix b/nixos/modules/services/networking/ntp/chrony.nix
index 1c752b45872f..dcfd211470d6 100644
--- a/nixos/modules/services/networking/ntp/chrony.nix
+++ b/nixos/modules/services/networking/ntp/chrony.nix
@@ -318,6 +318,13 @@ in
           Alternatively, disable this behaviour by `services.chrony.enableRTCTrimming = false;`
         '';
       }
+      {
+        assertion = !(cfg.enable && config.environment.memoryAllocator.provider == "graphene-hardened");
+        message = ''
+          Chrony doesn't work with the graphene-hardened memory allocator set by
+          `environment.memoryAllocator.provider`.
+        '';
+      }
     ];
   };
 }
diff --git a/nixos/tests/chrony.nix b/nixos/tests/chrony.nix
index e3999596fd22..88c75d5648d0 100644
--- a/nixos/tests/chrony.nix
+++ b/nixos/tests/chrony.nix
@@ -13,7 +13,6 @@ import ./make-test-python.nix (
 
         specialisation.hardened.configuration = {
           services.chrony.enableMemoryLocking = true;
-          environment.memoryAllocator.provider = "graphene-hardened";
         };
       };
     };
