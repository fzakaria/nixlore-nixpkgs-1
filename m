From: "Tahlon Brahic" <104690672+TahlonBrahic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Change default vt to 2 in order to avoid bootlogs overlapping tuigreet.
Date: Wed, 09 Oct 2024 00:44:40 +0000
Message-ID: <347379.patch.13e44716b4d9@nixpkgs.nixlore.dev>
In-Reply-To: <347379@nixpkgs.nixlore.dev>
References: <347379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347379/commits/13e44716b4d9fcb475c8f206a5ad6f90a99c5cc7
X-GitHub-Login: tahlonbrahic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes problems mention in various posts such as this one: https://www.reddit.com/r/NixOS/comments/11jscva/nixos_tuigreet_and_systemd/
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
