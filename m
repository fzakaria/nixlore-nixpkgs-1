From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] luaPackages.nlua: add meta.mainProgram
Date: Sun, 17 Nov 2024 15:27:21 +0000
Message-ID: <356736.patch.5ddb51f4e9e3@nixpkgs.nixlore.dev>
In-Reply-To: <356736@nixpkgs.nixlore.dev>
References: <356736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356736/commits/5ddb51f4e9e38656b1183cc2e54463f6b4dc7994
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/overrides.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index 70323e1a9777..5bfd705e9b6e 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -703,6 +703,7 @@ in
       sed -i -e "1 s|.*|#\!${coreutils}/bin/env -S ${neovim-unwrapped}/bin/nvim -l|" "$out/bin/nlua"
       '';
     dontPatchShebangs = true;
+    meta.mainProgram = "nlua";
   });
 
   psl = prev.psl.overrideAttrs (drv: {
