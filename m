From: "Ben Millwood" <thebenmachine+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/factorio: correct extraSettings example
Date: Wed, 23 Oct 2024 19:45:12 +0000
Message-ID: <350769.patch.43377c06f331@nixpkgs.nixlore.dev>
In-Reply-To: <350769@nixpkgs.nixlore.dev>
References: <350769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350769/commits/43377c06f331916e377ff7fd8ae27a1e95e00a9d
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"admins" isn't a server setting, so this example wouldn't actually work.
"max_players" is the first thing I saw in the [example server settings
file][1] that hasn't already been encoded in the options.

[1]: https://github.com/wube/factorio-data/blob/master/server-settings.example.json
---
 nixos/modules/services/games/factorio.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/games/factorio.nix b/nixos/modules/services/games/factorio.nix
index a9a4f386e060..7d5014e006f9 100644
--- a/nixos/modules/services/games/factorio.nix
+++ b/nixos/modules/services/games/factorio.nix
@@ -177,7 +177,7 @@ in
       extraSettings = lib.mkOption {
         type = lib.types.attrs;
         default = {};
-        example = { admins = [ "username" ];};
+        example = { max_players = 64; };
         description = ''
           Extra game configuration that will go into server-settings.json
         '';
