From: "Arthur Gautier" <arthur.gautier@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsStatic.ruff: ignore tests
Date: Sun, 01 Dec 2024 06:15:36 +0000
Message-ID: <360680.patch.5394f263ce2f@nixpkgs.nixlore.dev>
In-Reply-To: <360680@nixpkgs.nixlore.dev>
References: <360680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360680/commits/5394f263ce2f8b364d21eae10c9d08475d3011f0
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

doctests do not appear to respect the linker option set in
`.cargo/config.toml`.

Until this gets fixed, tests are disabled on static builds.

error:
```
---- crates/red_knot_python_semantic/src/module_name.rs - module_name::ModuleName::parent (line 84) stdout ----
error: linker `cc` not found
  |
  = note: No such file or directory (os error 2)

error: aborting due to 1 previous error

Couldn't compile the test.
```
---
 pkgs/by-name/ru/ruff/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ru/ruff/package.nix b/pkgs/by-name/ru/ruff/package.nix
index ea326706b008..6fd163a518cd 100644
--- a/pkgs/by-name/ru/ruff/package.nix
+++ b/pkgs/by-name/ru/ruff/package.nix
@@ -71,7 +71,10 @@ python3Packages.buildPythonPackage rec {
 
   # Run cargo tests
   cargoCheckType = "debug";
-  postInstallCheck = ''
+  # tests do not appear to respect linker options on doctests
+  # Upstream issue: https://github.com/rust-lang/cargo/issues/14189
+  # This causes errors like "error: linker `cc` not found" on static builds
+  postInstallCheck = lib.optionalString (!stdenv.hostPlatform.isStatic) ''
     cargoCheckHook
   '';
 
