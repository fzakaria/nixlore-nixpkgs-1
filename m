From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: 8.0.8 -> 9.0.0
Date: Sun, 23 Feb 2025 12:32:38 +0000
Message-ID: <384150.r2635562579@nixpkgs.nixlore.dev>
In-Reply-To: <384150@nixpkgs.nixlore.dev>
References: <384150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384150#pullrequestreview-2635562579
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 384150`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- kicadAddons.kikit
- kicadAddons.kikit-library
- kikit
- kikit.dist

  :white_check_mark: 12 packages built:

- kicad
- kicad-small
- kicad-testing
- kicad-testing-small
- kicad-unstable
- kicad-unstable-small
- python312Packages.kicad
- python312Packages.pcbnewtransition
- python312Packages.pcbnewtransition.dist
- python313Packages.kicad
- python313Packages.pcbnewtransition
- python313Packages.pcbnewtransition.dist
```
error: builder for '/nix/store/hbc0p5i0vmx1qg7fyxlaz8bmchz4aq72-kikit-1.6.0.drv' failed with exit code 2;
       last 25 log lines:
       > # 12:16:23: Error: Directory '/homeless-shelter' couldn't be created (error 13: Permission denied)
       > # 12:16:23: Error: Directory '/homeless-shelter/.config/kicad/9.0' couldn't be created (error 2: No such file or directory)
       > # An error occurred: No board edges found
       > # No output files produced
       > not ok 42 Steel stencils with cutout
```
kikit might need a `writableTmpDirAsHomeHook` hook as well as some other changes.
Looks like https://github.com/NixOS/nixpkgs/pull/383480 is necessary for KiCad 9.0 support: https://github.com/yaqwsx/KiKit/releases/tag/v1.7.0
```patch
diff --git a/pkgs/by-name/ki/kikit/default.nix b/pkgs/by-name/ki/kikit/default.nix
index 69e7c4eef099..7db181e7204b 100644
--- a/pkgs/by-name/ki/kikit/default.nix
+++ b/pkgs/by-name/ki/kikit/default.nix
@@ -19,6 +19,7 @@
   pybars3,
   versioneer,
   shapely,
+  writableTmpDirAsHomeHook,
 }:
 let
   solidpython = callPackage ./solidpython { };
@@ -64,6 +65,7 @@ buildPythonApplication rec {
   nativeCheckInputs = [
     pytestCheckHook
     bats
+    writableTmpDirAsHomeHook
   ];
 
   pythonImportsCheck = [
```
