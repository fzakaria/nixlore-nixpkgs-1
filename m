From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/26] lib/tests/release.nix: run release-attrpaths-superset.nix
Date: Thu, 23 Nov 2023 09:36:02 +0000
Message-ID: <269403.patch.7287ec4fc4b6@nixpkgs.nixlore.dev>
In-Reply-To: <269403@nixpkgs.nixlore.dev>
References: <269403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269403/commits/7287ec4fc4b604e958a7580b50c62f0a7c916fe7
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This verifies that release-attrpaths-superset.nix does not encounter
infinite recursion or non-tryEval-able failures.
---
 lib/tests/release.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/lib/tests/release.nix b/lib/tests/release.nix
index 843180490bb2..29fc6aa6a4e8 100644
--- a/lib/tests/release.nix
+++ b/lib/tests/release.nix
@@ -60,6 +60,15 @@ let
       echo "Running lib/tests/systems.nix"
       [[ $(nix-instantiate --eval --strict lib/tests/systems.nix | tee /dev/stderr) == '[ ]' ]];
 
+      cp -r ${../../pkgs} pkgs
+      cp -r ${../../default.nix} default.nix
+      cp -r ${../../nixos} nixos
+      cp -r ${../../maintainers} maintainers
+      cp -r ${../../.version} .version
+      cp -r ${../../doc} doc
+      echo "Running pkgs/top-level/release-attrpaths-superset.nix"
+      nix-instantiate --eval --strict --json pkgs/top-level/release-attrpaths-superset.nix -A names > /dev/null
+
       mkdir $out
       echo success > $out/${nix.version}
     '';
