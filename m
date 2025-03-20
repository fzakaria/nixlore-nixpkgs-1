From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luaPackages.tl: add mainProgram
Date: Thu, 20 Mar 2025 11:35:04 +0000
Message-ID: <391542.patch.e71a41b497b4@nixpkgs.nixlore.dev>
In-Reply-To: <391542@nixpkgs.nixlore.dev>
References: <391542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391542/commits/e71a41b497b498676d526f5dfe596882c213e158
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/overrides.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index 68ca4ed97f85..5bf89a654b84 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -1057,10 +1057,13 @@ in
     ];
   });
 
-  tl = prev.tl.overrideAttrs ({
+  tl = prev.tl.overrideAttrs (oa: {
     preConfigure = ''
       rm luarocks.lock
     '';
+    meta = oa.meta // {
+      mainProgram = "tl";
+    };
   });
 
   toml-edit = prev.toml-edit.overrideAttrs (oa: {
