From: "a-kenji" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/hebbot: Fix systemd service
Date: Wed, 06 Nov 2024 23:03:31 +0000
Message-ID: <354098.patch.16970e3252d0@nixpkgs.nixlore.dev>
In-Reply-To: <354098@nixpkgs.nixlore.dev>
References: <354098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354098/commits/16970e3252d0c4561d1a219bb2327fb10890dbaa
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/matrix/hebbot.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/matrix/hebbot.nix b/nixos/modules/services/matrix/hebbot.nix
index 9f344fbe08d0..ba676422ca1f 100644
--- a/nixos/modules/services/matrix/hebbot.nix
+++ b/nixos/modules/services/matrix/hebbot.nix
@@ -70,7 +70,7 @@ in
           LoadCredential = "bot-password-file:${cfg.botPasswordFile}";
           RestartSec = "10s";
           StateDirectory = "hebbot";
-          WorkingDirectory = "hebbot";
+          WorkingDirectory = "/var/lib/hebbot";
       };
     };
   };
