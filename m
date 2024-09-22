From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 56/64] nixos/coturn: tmpfiles.rules -> tmpfiles.settings
Date: Sun, 22 Sep 2024 20:20:13 +0000
Message-ID: <343796.patch.3f1cf3e6b619@nixpkgs.nixlore.dev>
In-Reply-To: <343796@nixpkgs.nixlore.dev>
References: <343796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343796/commits/3f1cf3e6b619aaf4739b8e09b35e7dfb7db71b77
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/coturn.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/coturn.nix b/nixos/modules/services/networking/coturn.nix
index 40c157d1006e..5111782379ee 100644
--- a/nixos/modules/services/networking/coturn.nix
+++ b/nixos/modules/services/networking/coturn.nix
@@ -358,8 +358,10 @@ in {
           Restart = "on-abort";
         };
       };
-    systemd.tmpfiles.rules = [
-      "d  /run/coturn 0700 turnserver turnserver - -"
-    ];
+    systemd.tmpfiles.settings."10-coturn"."/run/coturn".d = {
+      user = "turnserver";
+      group = "turnserver";
+      mode = "0700";
+    };
   }]));
 }
