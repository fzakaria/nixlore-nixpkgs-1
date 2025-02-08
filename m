From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vim-language-server: fix noBrokenSymlinks complaint
Date: Sat, 08 Feb 2025 23:06:29 +0000
Message-ID: <380485.patch.1fe58534f03e@nixpkgs.nixlore.dev>
In-Reply-To: <380485@nixpkgs.nixlore.dev>
References: <380485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380485/commits/1fe58534f03edf5fd2c6268d6041fe12dab77d04
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #380470 .
---
 pkgs/by-name/vi/vim-language-server/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/vi/vim-language-server/package.nix b/pkgs/by-name/vi/vim-language-server/package.nix
index f09921ec890f..5854dd6923eb 100644
--- a/pkgs/by-name/vi/vim-language-server/package.nix
+++ b/pkgs/by-name/vi/vim-language-server/package.nix
@@ -36,6 +36,10 @@ stdenv.mkDerivation (finalAttrs: {
   preBuild = ''
     export NODE_OPTIONS=--openssl-legacy-provider
   '';
+  # Needed ever since noBrokenSymlinks was introduced
+  postInstall = ''
+    rm $out/lib/node_modules/vim-language-server/node_modules/.bin/node-which
+  '';
 
   meta = {
     description = "VImScript language server, LSP for vim script";
