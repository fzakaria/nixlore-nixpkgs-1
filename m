From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lua-language-server: add update script
Date: Thu, 06 Jun 2024 08:13:11 +0000
Message-ID: <317684.patch.d1c82d0dfcdf@nixpkgs.nixlore.dev>
In-Reply-To: <317684@nixpkgs.nixlore.dev>
References: <317684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317684/commits/d1c82d0dfcdf2af29f2b5326fdbf2e4f71de0c3a
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/language-servers/lua-language-server/default.nix     | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/tools/language-servers/lua-language-server/default.nix b/pkgs/development/tools/language-servers/lua-language-server/default.nix
index 53419ee4023f..d8ab54d9384b 100644
--- a/pkgs/development/tools/language-servers/lua-language-server/default.nix
+++ b/pkgs/development/tools/language-servers/lua-language-server/default.nix
@@ -7,6 +7,7 @@
   CoreFoundation,
   Foundation,
   ditto,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -84,6 +85,8 @@ stdenv.mkDerivation (finalAttrs: {
   # some tests require local networking
   __darwinAllowLocalNetworking = true;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "A language server that offers Lua language support";
     homepage = "https://github.com/luals/lua-language-server";
