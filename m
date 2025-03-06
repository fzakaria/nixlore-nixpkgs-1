From: "M0ustach3" <37956764+M0ustach3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] nixos/crowdsec: added default patterns from package output
Date: Thu, 06 Mar 2025 15:40:33 +0000
Message-ID: <387625.patch.70ddc1b40910@nixpkgs.nixlore.dev>
In-Reply-To: <387625@nixpkgs.nixlore.dev>
References: <387625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387625/commits/70ddc1b40910da73957fe58862d3d63049b76b71
X-GitHub-Login: M0ustach3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/crowdsec.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
index a0857054f52a..1528cef54c87 100644
--- a/nixos/modules/services/security/crowdsec.nix
+++ b/nixos/modules/services/security/crowdsec.nix
@@ -505,7 +505,7 @@ in
         name = "crowdsec-patterns";
         paths = [
           cfg.localConfig.patterns
-          (lib.attrsets.getOutput "patterns" cfg.package)
+          "${lib.attrsets.getOutput "out" cfg.package}/share/crowdsec/config/patterns/"
         ];
       };
 
