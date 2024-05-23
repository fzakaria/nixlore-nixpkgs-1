From: "Nanotwerp" <Nanotwerp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nix-ld: add `cfg.package` to `environment.systemPackages`
Date: Thu, 23 May 2024 04:13:10 +0000
Message-ID: <313859.patch.2f86e77b7fe9@nixpkgs.nixlore.dev>
In-Reply-To: <313859@nixpkgs.nixlore.dev>
References: <313859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313859/commits/2f86e77b7fe9f81cac6c2d7071f2bbbf765e4d00
X-GitHub-Login: Nanotwerp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/nix-ld.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/nix-ld.nix b/nixos/modules/programs/nix-ld.nix
index 770cccd13b50..e280b21b6c04 100644
--- a/nixos/modules/programs/nix-ld.nix
+++ b/nixos/modules/programs/nix-ld.nix
@@ -30,7 +30,7 @@ in
   config = lib.mkIf config.programs.nix-ld.enable {
     environment.ldso = "${cfg.package}/libexec/nix-ld";
 
-    environment.systemPackages = [ nix-ld-libraries ];
+    environment.systemPackages = [ cfg.package nix-ld-libraries ];
 
     environment.pathsToLink = [ "/share/nix-ld" ];
 
