From: "Valentin Gagarin" <valentin.gagarin@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] make a proper example
Date: Wed, 05 Jun 2024 09:03:42 +0000
Message-ID: <317392.patch.71f0dc5650ed@nixpkgs.nixlore.dev>
In-Reply-To: <317392@nixpkgs.nixlore.dev>
References: <317392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317392/commits/71f0dc5650ede803ed383d32ffaf6525f6f7e63f
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/haskell.section.md | 29 +++++++++++++++++++--
 1 file changed, 27 insertions(+), 2 deletions(-)

diff --git a/doc/languages-frameworks/haskell.section.md b/doc/languages-frameworks/haskell.section.md
index 8624ac562d66..7f7f2e6faa29 100644
--- a/doc/languages-frameworks/haskell.section.md
+++ b/doc/languages-frameworks/haskell.section.md
@@ -26,12 +26,37 @@ set and are re-exposed with a reduced dependency closure for convenience.
 (see `justStaticExecutables` or `separateBinOutput` below)
 
 The `haskellPackages` set includes at least one version of every package from [Hackage](https://hackage.haskell.org/) as well as some manually injected packages.
-Haskell packages can be searched on [search.nixos.org](https://search.nixos.org/packages?query=haskellPackages) or listed on the command line with [`nix-instantiate`](https://nixos.org/manual/nix/stable/command-ref/nix-instantiate):
+Haskell packages can be searched on [search.nixos.org](https://search.nixos.org/packages?query=haskellPackages) or listed on the command line with [`nix-instantiate`](https://nixos.org/manual/nix/stable/command-ref/nix-instantiate).
+
+:::{.example #example-list-haskellPackages}
+
+# List all Haskell packages in Nixpkgs
+
+The follwowing command evaluates a Nix expression that maps names of Haskell packages to their version, and displays the result as a JSON.
 
 ```shell-session
-nix-instantiate --eval -E 'builtins.attrNames (import <nixpkgs> {}).haskellPackages' --json | jq -r '.[]'
+nix-instantiate --strict --eval --json --expr "$(cat << EOF
+  with (import <nixpkgs> {}); with lib;
+  mapAttrs (k: v: v.version)
+    (filterAttrs (k: v: isDerivation v) haskellPackages)
+EOF
+)" | jq . | head -10
 ```
 
+```console
+{
+  "2captcha": "0.1.0.0",
+  "3d-graphics-examples": "0.0.0.2",
+  "3dmodels": "0.3.0",
+  "4Blocks": "0.2",
+  "AAI": "0.2.0.1",
+  "ABList": "0.0.3",
+  "AC-Angle": "1.0",
+  "AC-Boolean": "1.1.0",
+  "AC-BuildPlatform": "1.1.0",
+```
+:::
+
 The attribute names in `haskellPackages` always correspond with their name on
 Hackage. Since Hackage allows names that are not valid Nix without escaping,
 you need to take care when handling attribute names like `3dmodels`.
