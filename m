From: "Sophie Taylor" <sophie@spacekitteh.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] services.bind: run `named-checkconf` on generated configuration file
Date: Thu, 13 Mar 2025 00:40:15 +0000
Message-ID: <389401.patch.ca2f3b273583@nixpkgs.nixlore.dev>
In-Reply-To: <389401@nixpkgs.nixlore.dev>
References: <389401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389401/commits/ca2f3b273583acf5c0b52a23d81ee2fbb6ca1e4e
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/bind.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
index 39829eaa77ef..6c1e376f2670 100644
--- a/nixos/modules/services/networking/bind.nix
+++ b/nixos/modules/services/networking/bind.nix
@@ -49,8 +49,10 @@ let
     };
   };
 
-  confFile = pkgs.writeText "named.conf"
-    ''
+  confFile = pkgs.writeTextFile { name = "named.conf"; 
+      checkPhase = ''${bindPkg}/bin/named-checkconf -z $target'';
+      text = 
+      ''
       include "/etc/bind/rndc.key";
       controls {
         inet 127.0.0.1 allow {localhost;} keys {"rndc-key";};
@@ -98,6 +100,7 @@ let
             '')
           (lib.attrValues cfg.zones) }
     '';
+  };
 
 in
 
