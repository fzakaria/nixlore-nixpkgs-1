From: "Cosmic Horror" <CosmicHorrorDev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] to-html: Add shell completions
Date: Fri, 29 Nov 2024 17:59:58 +0000
Message-ID: <360178.patch.88f32cf694a7@nixpkgs.nixlore.dev>
In-Reply-To: <360178@nixpkgs.nixlore.dev>
References: <360178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360178/commits/88f32cf694a7f6fc16c2e5b80d615b8b317fa9c4
X-GitHub-Login: CosmicHorrorDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/to-html/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/to/to-html/package.nix b/pkgs/by-name/to/to-html/package.nix
index 493ceb60a054..cfa80570f50c 100644
--- a/pkgs/by-name/to/to-html/package.nix
+++ b/pkgs/by-name/to/to-html/package.nix
@@ -1,5 +1,6 @@
 { lib
 , fetchFromGitHub
+, installShellFiles
 , rustPlatform
 }:
 
@@ -19,6 +20,14 @@ rustPlatform.buildRustPackage rec {
   # Requires external resources
   doCheck = false;
 
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    installShellCompletion \
+      $releaseDir/build/to-html-*/out/to-html.{bash,fish} \
+      --zsh $releaseDir/build/to-html-*/out/_to-html
+  '';
+
   meta = {
     description = "Terminal wrapper for rendering a terminal on a website by converting ANSI escape sequences to HTML";
     mainProgram = "to-html";
