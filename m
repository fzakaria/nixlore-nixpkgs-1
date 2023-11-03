From: "oluceps" <i@oluceps.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/dae: add reloadTriggers
Date: Fri, 03 Nov 2023 16:45:08 +0000
Message-ID: <265270.patch.de2f125b0163@nixpkgs.nixlore.dev>
In-Reply-To: <265270@nixpkgs.nixlore.dev>
References: <265270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265270/commits/de2f125b01638f3ff02fe3ff54a433b1d6ca5c6b
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/dae.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/dae.nix b/nixos/modules/services/networking/dae.nix
index 7006dc7774e5..5a866f13732e 100644
--- a/nixos/modules/services/networking/dae.nix
+++ b/nixos/modules/services/networking/dae.nix
@@ -133,7 +133,7 @@ in
         in
         {
           wantedBy = [ "multi-user.target" ];
-          
+          reloadTriggers = [ configPath ];
           serviceConfig = {
             ExecStartPre = [ "" "${daeBin} validate -c ${configPath}" ]
               ++ (with lib; optional cfg.disableTxChecksumIpGeneric TxChecksumIpGenericWorkaround);
