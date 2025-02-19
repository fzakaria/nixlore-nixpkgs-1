From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.dbx: Mark broken on 3.12 and later
Date: Wed, 19 Feb 2025 19:13:56 +0000
Message-ID: <383459.patch.c0ad662d81b6@nixpkgs.nixlore.dev>
In-Reply-To: <383459@nixpkgs.nixlore.dev>
References: <383459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383459/commits/c0ad662d81b6699651eecaaa69e79b47951762cc
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dbx/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/db/dbx/package.nix b/pkgs/by-name/db/dbx/package.nix
index 0e82bd6029ea..b7ea88f4ca4d 100644
--- a/pkgs/by-name/db/dbx/package.nix
+++ b/pkgs/by-name/db/dbx/package.nix
@@ -112,5 +112,6 @@ python.pkgs.buildPythonApplication rec {
     changelog = "https://github.com/databrickslabs/dbx/blob/v${version}/CHANGELOG.md";
     license = lib.licenses.databricks-dbx;
     maintainers = with lib.maintainers; [ GuillaumeDesforges ];
+    broken = lib.versionAtLeast python.version "3.12"; # Depends on python.impl which was removed in 3.12
   };
 }
