From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] nixos/searx: don't delete /run/searx/ on init service restarts
Date: Sun, 06 Oct 2024 02:01:23 +0000
Message-ID: <346777.patch.1d4233675771@nixpkgs.nixlore.dev>
In-Reply-To: <346777@nixpkgs.nixlore.dev>
References: <346777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346777/commits/1d4233675771e0408a84ebe3d5fc19e8a3aeb143
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/searx.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/searx.nix b/nixos/modules/services/networking/searx.nix
index 6480062971bc..2a4c224f8e11 100644
--- a/nixos/modules/services/networking/searx.nix
+++ b/nixos/modules/services/networking/searx.nix
@@ -333,6 +333,7 @@ in
             User = "searx";
             RuntimeDirectory = "searx";
             RuntimeDirectoryMode = "750";
+            RuntimeDirectoryPreserve = "yes";
           }
           // optionalAttrs (cfg.environmentFile != null) {
             EnvironmentFile = cfg.environmentFile;
