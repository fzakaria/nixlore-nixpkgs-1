From: "Peter Lehmann" <xgwq@xnee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/routinator: fix service being always enabled
Date: Fri, 21 Feb 2025 22:54:41 +0000
Message-ID: <384068.patch.13ff2e039539@nixpkgs.nixlore.dev>
In-Reply-To: <384068@nixpkgs.nixlore.dev>
References: <384068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384068/commits/13ff2e039539503e0ffb5b1e4b4df8403aae3b23
X-GitHub-Login: peterablehmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/routinator.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/routinator.nix b/nixos/modules/services/networking/routinator.nix
index 6e693b0cd8e8..22b3c4aafd86 100644
--- a/nixos/modules/services/networking/routinator.nix
+++ b/nixos/modules/services/networking/routinator.nix
@@ -11,6 +11,7 @@ let
     getExe
     maintainers
     mkEnableOption
+    mkIf
     mkPackageOption
     mkOption
     types
@@ -135,7 +136,7 @@ in
     };
   };
 
-  config = {
+  config = mkIf cfg.enable {
     systemd.services.routinator = {
       description = "Routinator 3000 is free, open-source RPKI Relying Party software made by NLnet Labs.";
       wantedBy = [ "multi-user.target" ];
