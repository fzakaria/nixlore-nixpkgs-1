From: "chayleaf" <chayleaf-git@pavluk.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/appservice-discord: allow defining config in multiple places
Date: Thu, 06 Jun 2024 16:41:25 +0000
Message-ID: <317788.patch.19992917298c@nixpkgs.nixlore.dev>
In-Reply-To: <317788@nixpkgs.nixlore.dev>
References: <317788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317788/commits/19992917298c2d32fac639bc622b37a56dd96ad6
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/matrix/appservice-discord.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/matrix/appservice-discord.nix b/nixos/modules/services/matrix/appservice-discord.nix
index c2c3abb79f97..af2fb5f96367 100644
--- a/nixos/modules/services/matrix/appservice-discord.nix
+++ b/nixos/modules/services/matrix/appservice-discord.nix
@@ -19,8 +19,11 @@ in {
 
       settings = mkOption rec {
         # TODO: switch to types.config.json as prescribed by RFC42 once it's implemented
-        type = types.attrs;
-        apply = recursiveUpdate default;
+        type = types.attrs // {
+          merge = loc: foldl' (res: def: recursiveUpdate res def.value) {};
+          emptyValue = { value = default; };
+        };
+
         default = {
           database = {
             filename = "${dataDir}/discord.db";
