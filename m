From: "Janik H." <janik@aq0.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/unbound: drop networkmanager since it doesn't support unbound anymore
Date: Wed, 13 Mar 2024 08:53:58 +0000
Message-ID: <295547.patch.4147e50f1847@nixpkgs.nixlore.dev>
In-Reply-To: <295547@nixpkgs.nixlore.dev>
References: <295547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295547/commits/4147e50f18476deaeaa3a3516c727fb2724dd0a8
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/unbound.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
index 8438e472e11e..ab6c03cc0d02 100644
--- a/nixos/modules/services/networking/unbound.nix
+++ b/nixos/modules/services/networking/unbound.nix
@@ -229,8 +229,6 @@ in {
       resolvconf = {
         useLocalResolver = mkDefault true;
       };
-
-      networkmanager.dns = "unbound";
     };
 
     environment.etc."unbound/unbound.conf".source = confFile;
