From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nixos/syncthing: respect the dataDir option"
Date: Fri, 08 Dec 2023 09:23:23 +0000
Message-ID: <272850.patch.ce5094283865@nixpkgs.nixlore.dev>
In-Reply-To: <272850@nixpkgs.nixlore.dev>
References: <272850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272850/commits/ce5094283865950f81c22036b93a11703dcaf925
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 869fb5679742ba24ca8ec00a255aefc8762bfef2.
---
 nixos/modules/services/networking/syncthing.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
index 99d4d9eeffcc..03d1e8328ddd 100644
--- a/nixos/modules/services/networking/syncthing.nix
+++ b/nixos/modules/services/networking/syncthing.nix
@@ -659,9 +659,7 @@ in {
             ${cfg.package}/bin/syncthing \
               -no-browser \
               -gui-address=${if isUnixGui then "unix://" else ""}${cfg.guiAddress} \
-              -config=${cfg.configDir} \
-              -data=${cfg.dataDir} \
-              ${escapeShellArgs cfg.extraFlags}
+              -home=${cfg.configDir} ${escapeShellArgs cfg.extraFlags}
           '';
           MemoryDenyWriteExecute = true;
           NoNewPrivileges = true;
