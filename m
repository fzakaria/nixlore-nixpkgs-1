From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/40] azure-cli: add extensions-tool to tests
Date: Sat, 02 Nov 2024 11:36:13 +0000
Message-ID: <353094.patch.c63210f6e4d7@nixpkgs.nixlore.dev>
In-Reply-To: <353094@nixpkgs.nixlore.dev>
References: <353094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353094/commits/c63210f6e4d7d3a59eadf62f5a4d76fc01fc2652
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
---
 pkgs/by-name/az/azure-cli/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/az/azure-cli/package.nix b/pkgs/by-name/az/azure-cli/package.nix
index 539571b4fb6d..4744b7d109ee 100644
--- a/pkgs/by-name/az/azure-cli/package.nix
+++ b/pkgs/by-name/az/azure-cli/package.nix
@@ -380,6 +380,9 @@ py.pkgs.toPythonApplication (
             ${lib.getExe az} --version || exit 1
             touch $out
           '';
+
+        # Ensure the extensions-tool builds.
+        inherit (azure-cli) extensions-tool;
       };
 
       generate-extensions = writeScriptBin "${pname}-update-extensions" ''
