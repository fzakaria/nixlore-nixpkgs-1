From: "PopeRigby" <poperigby@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] Update nixos/modules/services/networking/rustical.nix
Date: Fri, 11 Jul 2025 00:00:50 +0000
Message-ID: <424188.patch.9c45cbc4e1be@nixpkgs.nixlore.dev>
In-Reply-To: <424188@nixpkgs.nixlore.dev>
References: <424188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424188/commits/9c45cbc4e1be4ecb27e55750d38c47228462bc07
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: h7x4 <h7x4@nani.wtf>
---
 nixos/modules/services/networking/rustical.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/networking/rustical.nix b/nixos/modules/services/networking/rustical.nix
index 729e41995c83..43085dcf277c 100644
--- a/nixos/modules/services/networking/rustical.nix
+++ b/nixos/modules/services/networking/rustical.nix
@@ -88,6 +88,8 @@ in
   };
 
   config = mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
     services.rustical.settings = {
       # We assume dataDir is used, so we require this value,
       # therefore no mkDefault
