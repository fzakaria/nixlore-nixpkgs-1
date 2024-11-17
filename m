From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] luaPackages.rtp-nvim: refactor checkPhase
Date: Sun, 17 Nov 2024 15:27:16 +0000
Message-ID: <356736.patch.342936ffd570@nixpkgs.nixlore.dev>
In-Reply-To: <356736@nixpkgs.nixlore.dev>
References: <356736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356736/commits/342936ffd5705b1b183fb3cce7a03ac3b7fdecb3
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move checkInputs into custom checkPhase so they propogate to vim plugin.
---
 pkgs/development/lua-modules/overrides.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index f927354a7cb9..26a99db05fd4 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -761,15 +761,14 @@ in
     };
   })) {};
 
-  rtp-nvim  = prev.rtp-nvim.overrideAttrs(oa: {
+  rtp-nvim = prev.rtp-nvim.overrideAttrs (oa: {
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
 
   rustaceanvim = prev.rustaceanvim.overrideAttrs (oa: {
