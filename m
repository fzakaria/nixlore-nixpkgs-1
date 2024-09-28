From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] luaPackages.neorg: remove forgotten debug
Date: Sat, 28 Sep 2024 21:36:49 +0000
Message-ID: <345188.patch.0d925c8b9ccc@nixpkgs.nixlore.dev>
In-Reply-To: <345188@nixpkgs.nixlore.dev>
References: <345188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345188/commits/0d925c8b9ccced63c626b03bc7dbefc61596b29d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/overrides.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index bc1a28c13539..a9a17c7a1711 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -588,7 +588,6 @@ in
 
   neorg = prev.neorg.overrideAttrs (oa: {
     postConfigure = ''
-      cat ''${rockspecFilename}
       substituteInPlace ''${rockspecFilename} \
         --replace-fail "'nvim-nio ~> 1.7'," "'nvim-nio >= 1.7'," \
         --replace-fail "'plenary.nvim == 0.1.4'," "'plenary.nvim',"
