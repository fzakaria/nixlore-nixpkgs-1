From: "Tahlon Brahic" <104690672+TahlonBrahic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Change default vt to 2 in order to avoid bootlogs overlapping tuigreet.
Date: Sat, 16 Nov 2024 05:14:32 +0000
Message-ID: <356366.patch.519f94bd72bf@nixpkgs.nixlore.dev>
In-Reply-To: <356366@nixpkgs.nixlore.dev>
References: <356366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356366/commits/519f94bd72bfcfff7718794c673cc67d2e500432
X-GitHub-Login: tahlonbrahic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes a common issue that has be changed manually by tuigreet users where boot logs will overlap the terminal on boot and make it difficult to log in. There will be no difference in functionality for others.
---
 nixos/modules/services/display-managers/greetd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/display-managers/greetd.nix b/nixos/modules/services/display-managers/greetd.nix
index 9774b6a4d12e..84b4d80c9fb6 100644
--- a/nixos/modules/services/display-managers/greetd.nix
+++ b/nixos/modules/services/display-managers/greetd.nix
@@ -38,7 +38,7 @@ in
 
     vt = lib.mkOption {
       type = lib.types.int;
-      default = 1;
+      default = 2;
       description = ''
         The virtual console (tty) that greetd should use. This option also disables getty on that tty.
       '';
