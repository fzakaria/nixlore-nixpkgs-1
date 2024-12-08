From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/zram-generator: add package to the environment
Date: Sun, 08 Dec 2024 07:15:17 +0000
Message-ID: <363103.patch.3e5dfc90f9a0@nixpkgs.nixlore.dev>
In-Reply-To: <363103@nixpkgs.nixlore.dev>
References: <363103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363103/commits/3e5dfc90f9a002fd09bac5ed5c5e61c990e79c72
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/system/zram-generator.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/system/zram-generator.nix b/nixos/modules/services/system/zram-generator.nix
index 987f1775cccc..fcf138027492 100644
--- a/nixos/modules/services/system/zram-generator.nix
+++ b/nixos/modules/services/system/zram-generator.nix
@@ -33,6 +33,7 @@ in
     systemd.packages = [ cfg.package ];
     systemd.services."systemd-zram-setup@".path = [ pkgs.util-linux ]; # for mkswap
 
+    environment.systemPackages = [ cfg.package ];
     environment.etc."systemd/zram-generator.conf".source = settingsFormat.generate "zram-generator.conf" cfg.settings;
   };
 }
