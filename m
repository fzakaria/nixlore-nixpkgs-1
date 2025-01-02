From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/zfs-replication: add --verbose to command line arguments
Date: Thu, 02 Jan 2025 07:49:24 +0000
Message-ID: <370150.patch.28f43d4628fc@nixpkgs.nixlore.dev>
In-Reply-To: <370150@nixpkgs.nixlore.dev>
References: <370150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370150/commits/28f43d4628fc7f1d039efde754fce409a7788994
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/zfs-replication.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/backup/zfs-replication.nix b/nixos/modules/services/backup/zfs-replication.nix
index 063ddf6a79d7..3828db386f66 100644
--- a/nixos/modules/services/backup/zfs-replication.nix
+++ b/nixos/modules/services/backup/zfs-replication.nix
@@ -80,6 +80,7 @@ in
         let
           args = lib.map lib.escapeShellArg (
             [
+              "--verbose"
               "--user"
               cfg.username
               "--identity-file"
