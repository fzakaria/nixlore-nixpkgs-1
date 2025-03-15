From: "Curtis Jones" <mail@curtisjones.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paru: correct shell completion file names
Date: Sat, 15 Mar 2025 04:47:16 +0000
Message-ID: <390016.patch.f7a112205027@nixpkgs.nixlore.dev>
In-Reply-To: <390016@nixpkgs.nixlore.dev>
References: <390016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390016/commits/f7a112205027ea066c90b7764ea888768a3794cf
X-GitHub-Login: ikubetoomuzik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously the package was installing blank shell completion files.

i.e: `share/zsh/site-functions/_zsh` instead of
`share/zsh/site-functions/_paru`
---
 pkgs/by-name/pa/paru/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/paru/package.nix b/pkgs/by-name/pa/paru/package.nix
index 8f8780a8a548..52278491e4ed 100644
--- a/pkgs/by-name/pa/paru/package.nix
+++ b/pkgs/by-name/pa/paru/package.nix
@@ -53,9 +53,9 @@ rustPlatform.buildRustPackage rec {
 
   postInstall = ''
     installManPage man/paru.8 man/paru.conf.5
-    installShellCompletion --bash completions/bash
-    installShellCompletion --fish completions/fish
-    installShellCompletion --zsh completions/zsh
+    installShellCompletion --name paru.bash --bash completions/bash
+    installShellCompletion --name paru.fish --fish completions/fish
+    installShellCompletion --name _paru --zsh completions/zsh
     cp -r locale "$out/share/"
   '';
 
