From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] azure-cli.generate-extensions: use writeShellScriptBin to fix missing shebang
Date: Mon, 11 Nov 2024 09:29:00 +0000
Message-ID: <355163.patch.9d9f820589ae@nixpkgs.nixlore.dev>
In-Reply-To: <355163@nixpkgs.nixlore.dev>
References: <355163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355163/commits/9d9f820589ae6e565b1b1ae1f37681e128d0d933
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
---
 pkgs/by-name/az/azure-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/az/azure-cli/package.nix b/pkgs/by-name/az/azure-cli/package.nix
index f3d04f22f05a..33b2a2fee37d 100644
--- a/pkgs/by-name/az/azure-cli/package.nix
+++ b/pkgs/by-name/az/azure-cli/package.nix
@@ -8,7 +8,7 @@
   runCommand,
   installShellFiles,
   python3,
-  writeScriptBin,
+  writeShellScriptBin,
 
   black,
   isort,
@@ -387,7 +387,7 @@ py.pkgs.toPythonApplication (
         inherit (azure-cli) extensions-tool;
       };
 
-      generate-extensions = writeScriptBin "${pname}-update-extensions" ''
+      generate-extensions = writeShellScriptBin "${pname}-update-extensions" ''
         ${lib.getExe azure-cli.extensions-tool} --cli-version ${azure-cli.version} --commit
       '';
 
