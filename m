From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lua-language-server: disable tests on darwin
Date: Thu, 10 Oct 2024 16:46:33 +0000
Message-ID: <347769.patch.6cf840832b15@nixpkgs.nixlore.dev>
In-Reply-To: <347769@nixpkgs.nixlore.dev>
References: <347769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347769/commits/6cf840832b15f4d1e1fd5b78b8624d050af7b5f7
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/language-servers/lua-language-server/default.nix    | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/language-servers/lua-language-server/default.nix b/pkgs/development/tools/language-servers/lua-language-server/default.nix
index f3b40cfae31f..4f66707467dc 100644
--- a/pkgs/development/tools/language-servers/lua-language-server/default.nix
+++ b/pkgs/development/tools/language-servers/lua-language-server/default.nix
@@ -61,7 +61,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   postBuild = ''
     popd
-    ./3rd/luamake/luamake rebuild
+    # https://github.com/NixOS/nixpkgs/issues/347742
+    ./3rd/luamake/luamake rebuild \
+      ${if stdenv.hostPlatform.isDarwin then "--notest" else ""}
   '';
 
   installPhase = ''
