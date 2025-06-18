From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] vectorcode: move installShellFiles to nativeBuildInputs
Date: Wed, 18 Jun 2025 11:46:27 +0000
Message-ID: <417811.patch.663fb4f23e83@nixpkgs.nixlore.dev>
In-Reply-To: <417811@nixpkgs.nixlore.dev>
References: <417811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417811/commits/663fb4f23e837d1094fba8f6f2449deeae1b560a
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was accidentally in `nativeCheckInputs`, so the build fails when
`doCheck = false`.
---
 pkgs/by-name/ve/vectorcode/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ve/vectorcode/package.nix b/pkgs/by-name/ve/vectorcode/package.nix
index 8d69ef0eb627..6113bfa084ca 100644
--- a/pkgs/by-name/ve/vectorcode/package.nix
+++ b/pkgs/by-name/ve/vectorcode/package.nix
@@ -107,6 +107,10 @@ python.pkgs.buildPythonApplication rec {
     ];
   };
 
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
   postInstall = ''
     $out/bin/vectorcode --print-completion=bash >vectorcode.bash
     $out/bin/vectorcode --print-completion=zsh >vectorcode.zsh
@@ -127,7 +131,6 @@ python.pkgs.buildPythonApplication rec {
 
   nativeCheckInputs =
     [
-      installShellFiles
       versionCheckHook
     ]
     ++ (with python.pkgs; [
