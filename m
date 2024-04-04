From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/borgbackup: fix network-online.target warning
Date: Thu, 04 Apr 2024 11:51:35 +0000
Message-ID: <301528.patch.44fd320df69d@nixpkgs.nixlore.dev>
In-Reply-To: <301528@nixpkgs.nixlore.dev>
References: <301528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301528/commits/44fd320df69d7331ff94d5e6975281b5d41efd26
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

service runs after network-online.target but doesn't depend on it.
---
 nixos/modules/services/backup/borgbackup.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
index 6f4455d3be60..4c53b94beffc 100644
--- a/nixos/modules/services/backup/borgbackup.nix
+++ b/nixos/modules/services/backup/borgbackup.nix
@@ -123,6 +123,7 @@ let
       };
       # if remote-backup wait for network
       after = optional (cfg.persistentTimer && !isLocalPath cfg.repo) "network-online.target";
+      wants = optional (cfg.persistentTimer && !isLocalPath cfg.repo) "network-online.target";
     };
 
   # utility function around makeWrapper
