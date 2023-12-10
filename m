From: "Julio Tain Sueiras" <juliosueiras@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] Update sysbox module
Date: Sun, 10 Dec 2023 01:07:38 +0000
Message-ID: <273241.patch.c92dbded09f4@nixpkgs.nixlore.dev>
In-Reply-To: <273241@nixpkgs.nixlore.dev>
References: <273241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273241/commits/c92dbded09f4a3a072ea5a828588832116cb2494
X-GitHub-Login: juliosueiras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/sysbox.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/sysbox.nix b/nixos/modules/virtualisation/sysbox.nix
index 6634d1abf5da..57b5f333c82e 100644
--- a/nixos/modules/virtualisation/sysbox.nix
+++ b/nixos/modules/virtualisation/sysbox.nix
@@ -25,7 +25,7 @@ in
 
   ###### implementation
 
-  config = mkIf cfg.enable (mkMerge [{
+  config = mkIf cfg.enable {
       systemd.services.sysbox-mgr = {
         description = "Sysbox Manager Service";
         wantedBy = [ "multi-user.target" ];
@@ -66,5 +66,5 @@ in
           message = "Sysbox require docker to be functional";
         }
       ];
-  ]);
+  };
 }
