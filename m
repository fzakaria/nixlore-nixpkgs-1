From: "Gabe Venberg" <gabevenberg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/restic-rest-server Fixed htpasswd-path when null.
Date: Fri, 18 Apr 2025 09:33:28 +0000
Message-ID: <399692.patch.d6522c6fa386@nixpkgs.nixlore.dev>
In-Reply-To: <399692@nixpkgs.nixlore.dev>
References: <399692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399692/commits/d6522c6fa386efdcbc98c8adb70aa59efa84d8e0
X-GitHub-Login: gabevenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made a bad assumption about htpasswd-path's default.
---
 nixos/modules/services/backup/restic-rest-server.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/backup/restic-rest-server.nix b/nixos/modules/services/backup/restic-rest-server.nix
index 2f82c406c415..f1b81d451a73 100644
--- a/nixos/modules/services/backup/restic-rest-server.nix
+++ b/nixos/modules/services/backup/restic-rest-server.nix
@@ -90,7 +90,7 @@ in
         ExecStart = ''
           ${cfg.package}/bin/rest-server \
           --path ${cfg.dataDir} \
-          --htpasswd-file ${cfg.htpasswd-file} \
+          ${lib.optionalString (cfg.htpasswd-file != null) "--htpasswd-file ${cfg.htpasswd-file}"} \
           ${lib.optionalString cfg.appendOnly "--append-only"} \
           ${lib.optionalString cfg.privateRepos "--private-repos"} \
           ${lib.optionalString cfg.prometheus "--prometheus"} \
@@ -119,7 +119,7 @@ in
         ProtectControlGroups = true;
         PrivateDevices = true;
         ReadWritePaths = [ cfg.dataDir ];
-        ReadOnlyPaths = [ cfg.htpasswd-file ];
+        ReadOnlyPaths = lib.optional (cfg.htpasswd-file != null) cfg.htpasswd-file;
         RemoveIPC = true;
         RestrictAddressFamilies = "none";
         RestrictNamespaces = true;
