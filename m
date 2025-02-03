From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] audible-cli: use `addBinToPathHook`
Date: Mon, 03 Feb 2025 21:22:54 +0000
Message-ID: <379187.patch.b613464a62ba@nixpkgs.nixlore.dev>
In-Reply-To: <379187@nixpkgs.nixlore.dev>
References: <379187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379187/commits/b613464a62bafeaaab19f10a14f62a8019d85914
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/audible-cli/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/au/audible-cli/package.nix b/pkgs/by-name/au/audible-cli/package.nix
index 88a8bfd55c0d..4405384f234b 100644
--- a/pkgs/by-name/au/audible-cli/package.nix
+++ b/pkgs/by-name/au/audible-cli/package.nix
@@ -2,6 +2,7 @@
   lib,
   python3Packages,
   fetchFromGitHub,
+  addBinToPathHook,
   installShellFiles,
   nix-update-script,
 }:
@@ -24,6 +25,7 @@ python3Packages.buildPythonApplication rec {
       setuptools
     ]
     ++ [
+      addBinToPathHook
       installShellFiles
     ];
 
@@ -46,7 +48,6 @@ python3Packages.buildPythonApplication rec {
   ];
 
   postInstall = ''
-    export PATH=$out/bin:$PATH
     installShellCompletion --cmd audible \
       --bash <(source utils/code_completion/audible-complete-bash.sh) \
       --fish <(source utils/code_completion/audible-complete-zsh-fish.sh) \
