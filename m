From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/zfs-replication: add --verbose to command line arguments
Date: Thu, 02 Jan 2025 10:54:55 +0000
Message-ID: <370183.patch.95a171af367b@nixpkgs.nixlore.dev>
In-Reply-To: <370183@nixpkgs.nixlore.dev>
References: <370183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370183/commits/95a171af367ba1f6743f91f867f5e78df3c1a29e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 28f43d4628fc7f1d039efde754fce409a7788994)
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
