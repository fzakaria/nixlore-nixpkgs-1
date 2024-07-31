From: "Konrad Malik" <konrad.malik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lua-language-server: remove -E flag
Date: Wed, 31 Jul 2024 13:16:03 +0000
Message-ID: <331289.patch.b70188c076c3@nixpkgs.nixlore.dev>
In-Reply-To: <331289@nixpkgs.nixlore.dev>
References: <331289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331289/commits/b70188c076c338c0412a0ad14187ebce09095e21
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/LuaLS/lua-language-server/issues/2683
---
 .../tools/language-servers/lua-language-server/default.nix     | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/tools/language-servers/lua-language-server/default.nix b/pkgs/development/tools/language-servers/lua-language-server/default.nix
index 8bdcd20cdb53..0f46e84df97f 100644
--- a/pkgs/development/tools/language-servers/lua-language-server/default.nix
+++ b/pkgs/development/tools/language-servers/lua-language-server/default.nix
@@ -75,8 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     makeWrapper "$out"/share/lua-language-server/bin/lua-language-server \
       $out/bin/lua-language-server \
-      --add-flags "-E $out/share/lua-language-server/main.lua \
-      --logpath=\''${XDG_CACHE_HOME:-\$HOME/.cache}/lua-language-server/log \
+      --add-flags "--logpath=\''${XDG_CACHE_HOME:-\$HOME/.cache}/lua-language-server/log \
       --metapath=\''${XDG_CACHE_HOME:-\$HOME/.cache}/lua-language-server/meta"
 
     runHook postInstall
