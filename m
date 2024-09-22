From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 63/64] nixos/duplicity: tmpfiles.rules -> tmpfiles.settings
Date: Sun, 22 Sep 2024 20:20:20 +0000
Message-ID: <343796.patch.7aedfd97abf3@nixpkgs.nixlore.dev>
In-Reply-To: <343796@nixpkgs.nixlore.dev>
References: <343796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343796/commits/7aedfd97abf3b2ff5aea085abbe431bcd00e9921
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/duplicity.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/duplicity.nix b/nixos/modules/services/backup/duplicity.nix
index 46625ec5460e..e021fd197839 100644
--- a/nixos/modules/services/backup/duplicity.nix
+++ b/nixos/modules/services/backup/duplicity.nix
@@ -197,7 +197,11 @@ in
         startAt = cfg.frequency;
       };
 
-      tmpfiles.rules = optional (localTarget != null) "d ${localTarget} 0700 root root -";
+      tmpfiles.settings."10-duplicity".${localTarget}.d = {
+        user = "root";
+        group = "root";
+        mode = "0700";
+      };
     };
 
     assertions = singleton {
