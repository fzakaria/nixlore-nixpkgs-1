From: "aktaboot" <aktaboot@me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lorri: disable ProtectHome
Date: Sun, 17 Dec 2023 21:47:09 +0000
Message-ID: <275074.patch.ce1c826b68bd@nixpkgs.nixlore.dev>
In-Reply-To: <275074@nixpkgs.nixlore.dev>
References: <275074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275074/commits/ce1c826b68bd297028779c80d6d7cd222efc4719
X-GitHub-Login: aktaboot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/nix-community/lorri/issues/98
---
 nixos/modules/services/development/lorri.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/development/lorri.nix b/nixos/modules/services/development/lorri.nix
index 74f56f5890fc..57d08f53ec9e 100644
--- a/nixos/modules/services/development/lorri.nix
+++ b/nixos/modules/services/development/lorri.nix
@@ -45,7 +45,7 @@ in {
         ExecStart = "${cfg.package}/bin/lorri daemon";
         PrivateTmp = true;
         ProtectSystem = "strict";
-        ProtectHome = "read-only";
+        ProtectHome = "false";
         Restart = "on-failure";
       };
     };
