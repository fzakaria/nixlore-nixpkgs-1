From: "stevelr" <stevelr.git@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] removed bash count timer to defer to systemd timers. Changed systemd start timeout to 30 from the default 90 seconds, for faster-fail and to match previous behavior with count loop.
Date: Thu, 05 Dec 2024 22:17:21 +0000
Message-ID: <362218.patch.ff9b4d8ab880@nixpkgs.nixlore.dev>
In-Reply-To: <362218@nixpkgs.nixlore.dev>
References: <362218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362218/commits/ff9b4d8ab880d1a7bee792f9e7359d5318305404
X-GitHub-Login: stevelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: stevelr <stevelr.git@pm.me>
---
 nixos/modules/services/security/kanidm.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
index 2b4d38cf99c8..cc6f8b5904a8 100644
--- a/nixos/modules/services/security/kanidm.nix
+++ b/nixos/modules/services/security/kanidm.nix
@@ -125,6 +125,7 @@ let
       "@system-service"
       "~@privileged @resources @setuid @keyring"
     ];
+    TimeoutStartSec = 30;
     # Does not work well with the temporary root
     #UMask = "0066";
   };
@@ -192,12 +193,7 @@ let
         ${cfg.provision.instanceUrl}/status
     }
 
-    count=0
     while [[ ! "$(health_check)" =~ 'true' ]]; do
-      if [ $((count++)) -ge 30 ]; then
-        echo "Giving up after at least $count seconds ..."
-        exit 1
-      fi
       echo "Waiting for kanidm to start ..."
       sleep 1
     done
