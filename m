From: "Julio Tain Sueiras" <juliosueiras@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] Remove mkForce for extraOption
Date: Sun, 10 Dec 2023 01:07:43 +0000
Message-ID: <273241.patch.8239b414cffc@nixpkgs.nixlore.dev>
In-Reply-To: <273241@nixpkgs.nixlore.dev>
References: <273241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273241/commits/8239b414cffc366dbfb0bf71b8f3c5a009293c71
X-GitHub-Login: juliosueiras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/sysbox.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/sysbox.nix b/nixos/modules/virtualisation/sysbox.nix
index da464d09596b..14dc4e76bf10 100644
--- a/nixos/modules/virtualisation/sysbox.nix
+++ b/nixos/modules/virtualisation/sysbox.nix
@@ -57,7 +57,7 @@ in
       };
     };
 
-    virtualisation.docker.extraOptions = pkgs.lib.mkForce ''--add-runtime=sysbox=${cfg.package}/bin/sysbox-runc'';
+    virtualisation.docker.extraOptions = ''--add-runtime=sysbox=${cfg.package}/bin/sysbox-runc'';
 
     security.unprivilegedUsernsClone = true;
 
