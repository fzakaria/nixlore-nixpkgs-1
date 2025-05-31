From: "JuliusFreudenberger" <julius+git@jfreudenberger.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] readability-cli: add update script
Date: Sat, 31 May 2025 20:56:21 +0000
Message-ID: <412761.patch.7dbe012677b7@nixpkgs.nixlore.dev>
In-Reply-To: <412761@nixpkgs.nixlore.dev>
References: <412761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412761/commits/7dbe012677b72301af0b16e1ac8ba9f869b136b6
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/readability-cli/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/re/readability-cli/package.nix b/pkgs/by-name/re/readability-cli/package.nix
index ad6085c13a48..3db319640057 100644
--- a/pkgs/by-name/re/readability-cli/package.nix
+++ b/pkgs/by-name/re/readability-cli/package.nix
@@ -3,6 +3,7 @@
   buildNpmPackage,
   fetchFromGitLab,
   installShellFiles,
+  nix-update-script,
 }:
 
 buildNpmPackage (finalAttrs: {
@@ -35,6 +36,8 @@ buildNpmPackage (finalAttrs: {
       --zsh <(SHELL=zsh $out/bin/readable --completion)
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Firefox Reader Mode in your terminal - get useful text from a web page using Mozilla's Readability library";
     homepage = "https://gitlab.com/gardenappl/readability-cli";
