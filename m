From: "Andreas Bielawski" <brawl@nyanya.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tlrc: fix build on darwin
Date: Fri, 16 Aug 2024 12:28:05 +0000
Message-ID: <335106.patch.3a04556b13e6@nixpkgs.nixlore.dev>
In-Reply-To: <335106@nixpkgs.nixlore.dev>
References: <335106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335106/commits/3a04556b13e65952954474f2e1a336e3b803c56f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a14c557f663f0c58844ca44226f3032513ee09c3)
---
 pkgs/by-name/tl/tlrc/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/tl/tlrc/package.nix b/pkgs/by-name/tl/tlrc/package.nix
index 4faeff53e378..e0e46552352a 100644
--- a/pkgs/by-name/tl/tlrc/package.nix
+++ b/pkgs/by-name/tl/tlrc/package.nix
@@ -1,7 +1,9 @@
 { lib
+, stdenv
 , fetchFromGitHub
 , rustPlatform
 , installShellFiles
+, darwin
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -19,6 +21,10 @@ rustPlatform.buildRustPackage rec {
 
   nativeBuildInputs = [ installShellFiles ];
 
+  buildInputs = lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk.frameworks.Security
+  ];
+
   postInstall = ''
     installManPage tldr.1
     installShellCompletion completions/{tldr.bash,_tldr,tldr.fish}
