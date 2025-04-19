From: "sorki" <srk@48.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/moonraker: set default machine.provider to none if system control is disabled
Date: Sat, 19 Apr 2025 06:23:53 +0000
Message-ID: <399976.patch.7a6c5213ce7b@nixpkgs.nixlore.dev>
In-Reply-To: <399976@nixpkgs.nixlore.dev>
References: <399976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399976/commits/7a6c5213ce7be4aed8e9095de4f56a007bbed901
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This suppresses warnings about missing PolicyKit rules.
---
 nixos/modules/services/misc/moonraker.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/misc/moonraker.nix b/nixos/modules/services/misc/moonraker.nix
index 43d46a690915..9c6067634209 100644
--- a/nixos/modules/services/misc/moonraker.nix
+++ b/nixos/modules/services/misc/moonraker.nix
@@ -224,6 +224,8 @@ in
         platform = "linux";
         enable_estimator_updates = false;
       };
+      # suppress PolicyKit warnings if system control is disabled
+      machine.provider = lib.mkIf (!cfg.allowSystemControl) (lib.mkDefault "none");
     };
 
     security.polkit.extraConfig = lib.optionalString cfg.allowSystemControl ''
