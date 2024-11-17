From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] luaPackages.rustaceanvim: refactor checkPhase
Date: Sun, 17 Nov 2024 15:27:15 +0000
Message-ID: <356736.patch.55e9d7c44446@nixpkgs.nixlore.dev>
In-Reply-To: <356736@nixpkgs.nixlore.dev>
References: <356736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356736/commits/55e9d7c44446a1efd76139ccb7dd2f1824a70e25
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move checkInputs into custom checkPhase so they propogate to vim plugin.
---
 pkgs/development/lua-modules/overrides.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index 5e9adc307a2a..f927354a7cb9 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -772,15 +772,14 @@ in
       '';
   });
 
-  rustaceanvim  = prev.rustaceanvim.overrideAttrs(oa: {
+  rustaceanvim = prev.rustaceanvim.overrideAttrs (oa: {
     doCheck = lua.luaversion == "5.1";
-    nativeCheckInputs = [ final.nlua final.busted ];
     checkPhase = ''
       runHook preCheck
       export HOME=$(mktemp -d)
-      busted --lua=nlua
+      ${lib.getExe final.busted} --lua=${lib.getExe final.nlua}
       runHook postCheck
-      '';
+    '';
   });
 
   sqlite = prev.sqlite.overrideAttrs (drv: {
