From: "Maximilian Kienitz" <max@kienitz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/vsftpd: fix invalid implication in assertions
Date: Mon, 06 May 2024 18:26:54 +0000
Message-ID: <309615.patch.aa93972d0b59@nixpkgs.nixlore.dev>
In-Reply-To: <309615@nixpkgs.nixlore.dev>
References: <309615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309615/commits/aa93972d0b595dff3b0bd66821e5c45c076a6eb4
X-GitHub-Login: mkienitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/vsftpd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/vsftpd.nix b/nixos/modules/services/networking/vsftpd.nix
index 25f950600b91..07b93e92a750 100644
--- a/nixos/modules/services/networking/vsftpd.nix
+++ b/nixos/modules/services/networking/vsftpd.nix
@@ -278,7 +278,7 @@ in
       }
       {
         assertion = (cfg.enableVirtualUsers -> cfg.userDbPath != null)
-                 && (cfg.enableVirtualUsers -> cfg.localUsers != null);
+                 && (cfg.enableVirtualUsers -> cfg.localUsers);
         message = "vsftpd: If enableVirtualUsers is true, you need to setup both the userDbPath and localUsers options.";
       }];
 
