From: "ryota2357" <noreply@ryota2357.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-json-languageserver: add `vscode-json-language-server` symblink for compatibility
Date: Fri, 20 Jun 2025 06:33:29 +0000
Message-ID: <418336.patch.0af8fecc28c7@nixpkgs.nixlore.dev>
In-Reply-To: <418336@nixpkgs.nixlore.dev>
References: <418336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418336/commits/0af8fecc28c789bed854ad576d2759cd4985766b
X-GitHub-Login: ryota2357
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vs/vscode-json-languageserver/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/vs/vscode-json-languageserver/package.nix b/pkgs/by-name/vs/vscode-json-languageserver/package.nix
index c5ec7f4543d1..1a524fdc3188 100644
--- a/pkgs/by-name/vs/vscode-json-languageserver/package.nix
+++ b/pkgs/by-name/vs/vscode-json-languageserver/package.nix
@@ -30,6 +30,10 @@ buildNpmPackage (finalAttrs: {
 
   dontNpmBuild = true;
 
+  postInstall = ''
+    ln -s $out/bin/vscode-json-languageserver $out/bin/vscode-json-language-server
+  '';
+
   meta = {
     description = "JSON language server";
     homepage = "https://github.com/microsoft/vscode/tree/${finalAttrs.src.tag}/extensions/json-language-features/server";
