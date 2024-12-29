From: "Antoine 'toinux' Wam" <toinux@maison.local>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixel: Add UpdateScript
Date: Sun, 29 Dec 2024 13:39:35 +0000
Message-ID: <369124.patch.d4e0f0ad5498@nixpkgs.nixlore.dev>
In-Reply-To: <369124@nixpkgs.nixlore.dev>
References: <369124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369124/commits/d4e0f0ad5498e27a44e1305baa423d76240e0e4a
X-GitHub-Login: itzwam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixel/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ni/nixel/package.nix b/pkgs/by-name/ni/nixel/package.nix
index fcbfbb5b98d0..7a99a8ec3ac1 100644
--- a/pkgs/by-name/ni/nixel/package.nix
+++ b/pkgs/by-name/ni/nixel/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  nix-update-script,
   testers,
   nixel,
 }:
@@ -27,6 +28,7 @@ rustPlatform.buildRustPackage rec {
   passthru.tests = {
     version = testers.testVersion { package = nixel; };
   };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     description = "Lexer, Parser, Abstract Syntax Tree and Concrete Syntax Tree for the Nix Expressions Language";
