From: "Pablo Andres Dealbera" <dealberapablo07@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/bazarr: set systemd config KillSignal to SIGINT to fix timeout
Date: Wed, 14 Aug 2024 17:45:30 +0000
Message-ID: <334675.patch.189fc6cfbfd2@nixpkgs.nixlore.dev>
In-Reply-To: <334675@nixpkgs.nixlore.dev>
References: <334675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334675/commits/189fc6cfbfd2bd955f42a6fffe7a70033cf9cc1c
X-GitHub-Login: Pablo1107
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/bazarr.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/bazarr.nix b/nixos/modules/services/misc/bazarr.nix
index 99343a146a7a..76a26c2ebbf0 100644
--- a/nixos/modules/services/misc/bazarr.nix
+++ b/nixos/modules/services/misc/bazarr.nix
@@ -55,6 +55,7 @@ in
             --no-update True
         '';
         Restart = "on-failure";
+        KillSignal = "SIGINT";
       };
     };
 
