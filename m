From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/budgie: Switch notExcluded to disablePackageByName
Date: Sun, 01 Dec 2024 17:57:17 +0000
Message-ID: <360817.patch.821535a0390a@nixpkgs.nixlore.dev>
In-Reply-To: <360817@nixpkgs.nixlore.dev>
References: <360817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360817/commits/821535a0390abb7f9b554cc090a520a9a0ad889d
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, this check was inconsistent with `removePackagesByName` – the latter compares the packages using their names.
---
 nixos/modules/services/x11/desktop-managers/budgie.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/desktop-managers/budgie.nix b/nixos/modules/services/x11/desktop-managers/budgie.nix
index 42a828bcbcbc..a4cd957a95dc 100644
--- a/nixos/modules/services/x11/desktop-managers/budgie.nix
+++ b/nixos/modules/services/x11/desktop-managers/budgie.nix
@@ -44,7 +44,7 @@ let
     enableSshSocket = config.services.openssh.startWhenNeeded;
   };
 
-  notExcluded = pkg: (!(lib.elem pkg config.environment.budgie.excludePackages));
+  notExcluded = pkg: utils.disablePackageByName pkg config.environment.budgie.excludePackages;
 in {
   meta.maintainers = lib.teams.budgie.members;
 
