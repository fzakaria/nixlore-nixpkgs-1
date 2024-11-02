From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/40] azure-cli.extensions-tool: add final newline when writing json
Date: Sat, 02 Nov 2024 11:36:14 +0000
Message-ID: <353094.patch.3c1249c5d349@nixpkgs.nixlore.dev>
In-Reply-To: <353094@nixpkgs.nixlore.dev>
References: <353094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353094/commits/3c1249c5d3490b2886ed45db6c8d3ae9ee2bfa93
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
---
 pkgs/by-name/az/azure-cli/extensions-tool.py | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/az/azure-cli/extensions-tool.py b/pkgs/by-name/az/azure-cli/extensions-tool.py
index 8a9d6559e32a..7a6a6913e2a9 100644
--- a/pkgs/by-name/az/azure-cli/extensions-tool.py
+++ b/pkgs/by-name/az/azure-cli/extensions-tool.py
@@ -101,6 +101,7 @@ def _write_extension_set(extensions_generated: Path, extensions: Set[Ext]) -> No
     ls.sort(key=lambda e: e.pname)
     with open(extensions_generated, "w") as f:
         json.dump({ext.pname: asdict(ext) for ext in ls}, f, indent=2)
+        f.write("\n")
 
 
 def _convert_hash_digest_from_hex_to_b64_sri(s: str) -> str:
