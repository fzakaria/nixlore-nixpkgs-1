From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] javascript-typescript-langserver: remove broken symlinks
Date: Thu, 03 Apr 2025 16:11:58 +0000
Message-ID: <395792.patch.0a07e91eaa74@nixpkgs.nixlore.dev>
In-Reply-To: <395792@nixpkgs.nixlore.dev>
References: <395792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395792/commits/0a07e91eaa74aa123965d319f6be75d76d07c096
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/javascript-typescript-langserver/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ja/javascript-typescript-langserver/package.nix b/pkgs/by-name/ja/javascript-typescript-langserver/package.nix
index 46d6136d49ee..a68a6761872d 100644
--- a/pkgs/by-name/ja/javascript-typescript-langserver/package.nix
+++ b/pkgs/by-name/ja/javascript-typescript-langserver/package.nix
@@ -17,6 +17,10 @@ buildNpmPackage rec {
 
   npmDepsHash = "sha256-nHGTi1aH9YY01dzBeNyUEUEswrdjZPWaoycDVZZmIAA=";
 
+  postInstall = ''
+    find $out/lib/node_modules -xtype l -delete
+  '';
+
   meta = {
     description = "JavaScript and TypeScript code intelligence through the Language Server Protocol";
     homepage = "https://github.com/sourcegraph/javascript-typescript-langserver";
