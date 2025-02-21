From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crate2nix: prefer environment cargo
Date: Fri, 21 Feb 2025 21:18:07 +0000
Message-ID: <384044.patch.2fedaffffcb3@nixpkgs.nixlore.dev>
In-Reply-To: <384044@nixpkgs.nixlore.dev>
References: <384044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384044/commits/2fedaffffcb3c35b751a1a67002e6c94e7e2136c
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crate2nix/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cr/crate2nix/package.nix b/pkgs/by-name/cr/crate2nix/package.nix
index 274b70ac4321..94d3fd0ac316 100644
--- a/pkgs/by-name/cr/crate2nix/package.nix
+++ b/pkgs/by-name/cr/crate2nix/package.nix
@@ -35,7 +35,7 @@ rustPlatform.buildRustPackage rec {
 
   postInstall = ''
     wrapProgram $out/bin/crate2nix \
-      --prefix PATH ":" ${
+      --suffix PATH ":" ${
         lib.makeBinPath [
           cargo
           nix
