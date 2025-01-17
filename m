From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ast-grep: add updateScript
Date: Fri, 17 Jan 2025 18:32:26 +0000
Message-ID: <374605.patch.33747f4edd71@nixpkgs.nixlore.dev>
In-Reply-To: <374605@nixpkgs.nixlore.dev>
References: <374605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374605/commits/33747f4edd7143085c26abdc55fc5d4d9bc28f4b
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/ast-grep/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/as/ast-grep/package.nix b/pkgs/by-name/as/ast-grep/package.nix
index 4dc3ff39490c..93ffe79dc217 100644
--- a/pkgs/by-name/as/ast-grep/package.nix
+++ b/pkgs/by-name/as/ast-grep/package.nix
@@ -6,6 +6,7 @@
   installShellFiles,
   buildPackages,
   versionCheckHook,
+  nix-update-script,
   enableLegacySg ? false,
 }:
 
@@ -72,6 +73,8 @@ rustPlatform.buildRustPackage rec {
   versionCheckProgramArg = [ "--version" ];
   doInstallCheck = true;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     mainProgram = "ast-grep";
     description = "Fast and polyglot tool for code searching, linting, rewriting at large scale";
