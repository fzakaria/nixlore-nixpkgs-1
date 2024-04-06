From: "teto sse" <doctor-fakeemail@novadiscovery.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] luaPackages.haskell-tools-nvim: enable tests
Date: Sat, 06 Apr 2024 16:48:00 +0000
Message-ID: <302147.patch.a204cd05a1bd@nixpkgs.nixlore.dev>
In-Reply-To: <302147@nixpkgs.nixlore.dev>
References: <302147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302147/commits/a204cd05a1bdd471f4215207bf1421a06635affc
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

limited to 5.1 as nlua uses neovim as lua interpreter, which is 5.1
---
 pkgs/development/lua-modules/overrides.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index ce17a6f89ef3..45cd51b71753 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -480,6 +480,17 @@ in
     };
   });
 
+  haskell-tools-nvim  = prev.haskell-tools-nvim.overrideAttrs(oa: {
+    doCheck = lua.luaversion == "5.1";
+    nativeCheckInputs = [ final.nlua final.busted ];
+    checkPhase = ''
+      runHook preCheck
+      export HOME=$(mktemp -d)
+      busted --lua=nlua
+      runHook postCheck
+      '';
+  });
+
   plenary-nvim = prev.plenary-nvim.overrideAttrs (oa: {
     postPatch = ''
       sed -Ei lua/plenary/curl.lua \
