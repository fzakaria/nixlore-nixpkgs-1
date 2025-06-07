From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neocmakelsp: wrap with cmake
Date: Sat, 07 Jun 2025 23:56:17 +0000
Message-ID: <414872.patch.b8fc72be5db0@nixpkgs.nixlore.dev>
In-Reply-To: <414872@nixpkgs.nixlore.dev>
References: <414872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414872/commits/b8fc72be5db0c1b01d5be814069e445cc4ebab87
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neocmakelsp/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ne/neocmakelsp/package.nix b/pkgs/by-name/ne/neocmakelsp/package.nix
index d9b9aeb78848..a7ade2d4ad51 100644
--- a/pkgs/by-name/ne/neocmakelsp/package.nix
+++ b/pkgs/by-name/ne/neocmakelsp/package.nix
@@ -3,6 +3,8 @@
   rustPlatform,
   fetchFromGitHub,
   installShellFiles,
+  makeBinaryWrapper,
+  cmake,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -21,12 +23,15 @@ rustPlatform.buildRustPackage rec {
 
   nativeBuildInputs = [
     installShellFiles
+    makeBinaryWrapper
   ];
 
   postInstall = ''
     installShellCompletion --bash completions/bash/neocmakelsp
     installShellCompletion --fish completions/fish/neocmakelsp.fish
     installShellCompletion --zsh completions/zsh/_neocmakelsp
+
+    wrapProgram $out/bin/neocmakelsp --prefix PATH : ${lib.makeBinPath [ cmake ]}
   '';
 
   meta = {
