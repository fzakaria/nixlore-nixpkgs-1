From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/26] also document the dangers of mix-and-matching packages
Date: Wed, 26 Feb 2025 01:37:54 +0000
Message-ID: <385143.patch.212e6e3a15f9@nixpkgs.nixlore.dev>
In-Reply-To: <385143@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143/commits/212e6e3a15f9887afe0528b6cdae126009d1f463
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/auto-upgrade.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
index 6ae4149db1e6..81559e9add79 100644
--- a/nixos/modules/tasks/auto-upgrade.nix
+++ b/nixos/modules/tasks/auto-upgrade.nix
@@ -298,6 +298,12 @@ in
             };
           }
           ```
+
+          Note that you should be careful about where you use the desync: by using it you no
+          longer have a single nixpkgs evaluation, and mix-and-matching packages could lead
+          to unexpected results.
+          Most of the time, you should likely use one full container for each desync, this
+          way each nixos evaluation will be with a consistent set of packages.
         '';
 
         type = lib.types.attrsOf (
