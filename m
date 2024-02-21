From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nsncd: 3 seconds is way too low for a default timeout
Date: Wed, 21 Feb 2024 05:31:19 +0000
Message-ID: <290355.patch.8f582b0ebb79@nixpkgs.nixlore.dev>
In-Reply-To: <290355@nixpkgs.nixlore.dev>
References: <290355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290355/commits/8f582b0ebb792b1bba40acdf7e6217eaa52033a6
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/system/nscd.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/system/nscd.nix b/nixos/modules/services/system/nscd.nix
index 971dffbadc13..f52afad9eddd 100644
--- a/nixos/modules/services/system/nscd.nix
+++ b/nixos/modules/services/system/nscd.nix
@@ -134,6 +134,8 @@ in
             Group = cfg.group;
             RemoveIPC = true;
             PrivateTmp = true;
+            # https://github.com/twosigma/nsncd/pull/33/files#r1496927653
+            Environment = [ "NSNCD_HANDOFF_TIMEOUT=10" ];
             NoNewPrivileges = true;
             RestrictSUIDSGID = true;
             ProtectSystem = "strict";
