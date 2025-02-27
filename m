From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crate2nix: prefer environment cargo
Date: Thu, 27 Feb 2025 15:11:59 +0000
Message-ID: <385572.patch.fea8354adff4@nixpkgs.nixlore.dev>
In-Reply-To: <385572@nixpkgs.nixlore.dev>
References: <385572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385572/commits/fea8354adff4f5d40ee1f47ecf10ae5402fdd370
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2fedaffffcb3c35b751a1a67002e6c94e7e2136c)
---
 pkgs/by-name/cr/crate2nix/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cr/crate2nix/package.nix b/pkgs/by-name/cr/crate2nix/package.nix
index 8016d2db2fe2..a1396403a65a 100644
--- a/pkgs/by-name/cr/crate2nix/package.nix
+++ b/pkgs/by-name/cr/crate2nix/package.nix
@@ -34,7 +34,7 @@ rustPlatform.buildRustPackage rec {
 
   postInstall = ''
     wrapProgram $out/bin/crate2nix \
-      --prefix PATH ":" ${
+      --suffix PATH ":" ${
         lib.makeBinPath [
           cargo
           nix
