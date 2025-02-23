From: "Brian May" <brian@linuxpenguins.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vale-ls: allow overriding vale in PATH
Date: Sun, 23 Feb 2025 03:40:29 +0000
Message-ID: <384421.patch.96912b21bf97@nixpkgs.nixlore.dev>
In-Reply-To: <384421@nixpkgs.nixlore.dev>
References: <384421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384421/commits/96912b21bf97764dd6d6ad61ccb94e572c654789
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #383832
---
 pkgs/by-name/va/vale-ls/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/va/vale-ls/package.nix b/pkgs/by-name/va/vale-ls/package.nix
index 6fd99c0d44c7..056008249f69 100644
--- a/pkgs/by-name/va/vale-ls/package.nix
+++ b/pkgs/by-name/va/vale-ls/package.nix
@@ -56,7 +56,7 @@ rustPlatform.buildRustPackage rec {
 
   postInstall = ''
     wrapProgram $out/bin/vale-ls \
-      --prefix PATH : ${lib.makeBinPath [ vale ]}
+      --suffix PATH : ${lib.makeBinPath [ vale ]}
   '';
 
   meta = with lib; {
