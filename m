From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/64] nixos/singularity: tmpfiles.rules -> tmpfiles.settings
Date: Sun, 22 Sep 2024 20:19:55 +0000
Message-ID: <343796.patch.d27866e58018@nixpkgs.nixlore.dev>
In-Reply-To: <343796@nixpkgs.nixlore.dev>
References: <343796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343796/commits/d27866e580183b4c6a4d02f2dcdfccb039e3879a
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/singularity.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/programs/singularity.nix b/nixos/modules/programs/singularity.nix
index d1115b361593..743c7d6a1583 100644
--- a/nixos/modules/programs/singularity.nix
+++ b/nixos/modules/programs/singularity.nix
@@ -112,8 +112,12 @@ in
       group = "root";
       source = "${cfg.packageOverriden}/libexec/${cfg.packageOverriden.projectName}/bin/starter-suid.orig";
     };
-    systemd.tmpfiles.rules = lib.mkIf cfg.enableExternalLocalStateDir [
-      "d /var/lib/${cfg.packageOverriden.projectName}/mnt/session 0770 root root -"
-    ];
+    systemd.tmpfiles.settings."10-singularity" = lib.mkIf cfg.enableExternalLocalStateDir {
+      "/var/lib/${cfg.packageOverriden.projectName}/mnt/session".d = {
+        user = "root";
+        group = "root";
+        mode = "0770";
+      };
+    };
   };
 }
