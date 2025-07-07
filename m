From: "Charlotte Hartmann Paludo" <git@charlotteharludo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ddclient: fix: missing mkdir
Date: Mon, 07 Jul 2025 17:21:39 +0000
Message-ID: <423268.patch.98c75fb8b3f1@nixpkgs.nixlore.dev>
In-Reply-To: <423268@nixpkgs.nixlore.dev>
References: <423268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423268/commits/98c75fb8b3f197e14ee7d66ec726b32d27dcadd9
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/ddclient.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/ddclient.nix b/nixos/modules/services/networking/ddclient.nix
index 54e8423ebb74..bea64a6129f1 100644
--- a/nixos/modules/services/networking/ddclient.nix
+++ b/nixos/modules/services/networking/ddclient.nix
@@ -43,6 +43,7 @@ let
     ${lib.optionalString (cfg.configFile == null) (
       if (cfg.protocol == "nsupdate") then
         ''
+          mkdir /run/${RuntimeDirectory}
           install --mode=600 --owner=$USER ${cfg.passwordFile} /run/${RuntimeDirectory}/ddclient.key
         ''
       else if (cfg.passwordFile != null) then
