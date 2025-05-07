From: "sh4k095" <sh4k095@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ovito
Date: Wed, 07 May 2025 06:22:55 +0000
Message-ID: <404853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404853
X-GitHub-Login: sh4k095
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

1) I am currently following the unstable branch of nixpkgs. From my `flake.nix`:
```
  inputs = {
    nixpkgs = {
      url = "github:nixos/nixpkgs?ref=nixos-unstable";
    };
```
2) Attempting to install `ovito` (or running it inside a nix shell) results in a build error related to `Grid` (see below).

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/296543047

### Relevant log output
#### Last few lines of build output (containing the actual error):

```
[ 52%] Building CXX object src/ovito/grid/CMakeFiles/Grid.dir/modifier/VoxelGridColorCodingModifierDelegate.cpp.o
[ 52%] Building CXX object src/ovito/grid/CMakeFiles/Grid.dir/modifier/VoxelGridComputePropertyModifierDelegate.cpp.o
[ 52%] Building CXX object src/ovito/grid/CMakeFiles/Grid.dir/modifier/VoxelGridSliceModifierDelegate.cpp.o
make[1]: *** [CMakeFiles/Makefile2:2006: src/ovito/gui/desktop/CMakeFiles/Gui.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 53%] Linking CXX shared library ../../../lib/ovito/plugins/Grid.so
[ 53%] Built target Grid
make: *** [Makefile:146: all] Error 2
error: builder for '/nix/store/v4kxd4ggiwh7mgksaw912w1igfz9a502-ovito-3.11.1.drv' failed with exit code 2;
       last 25 log lines:
       > [ 51%] Building CXX object src/ovito/gui/desktop/CMakeFiles/Gui.dir/dialogs/ModifierTemplatesPage.cpp.o
       > [ 51%] Building CXX object src/ovito/gui/desktop/CMakeFiles/Gui.dir/dialogs/OverlayTemplatesPage.cpp.o
       > make[2]: *** [src/ovito/gui/desktop/CMakeFiles/Gui.dir/build.make:262: src/ovito/gui/desktop/CMakeFiles/Gui.dir/mainwin/data_inspector/DataInspectionApplet.cpp.o] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > [ 51%] Linking CXX shared library ../../../../lib/ovito/plugins/MeshMod.so
       > [ 51%] Built target MeshMod
       > [ 51%] Building CXX object src/ovito/grid/CMakeFiles/Grid.dir/objects/VoxelGrid.cpp.o
       > [ 51%] Building CXX object src/ovito/grid/CMakeFiles/Grid.dir/Grid_autogen/mocs_compilation.cpp.o
       > [ 51%] Building CXX object src/ovito/grid/CMakeFiles/Grid.dir/objects/VoxelGridVis.cpp.o
       > [ 51%] Building CXX object src/ovito/grid/CMakeFiles/Grid.dir/modifier/CreateIsosurfaceModifier.cpp.o
       > [ 51%] Building CXX object src/ovito/grid/CMakeFiles/Grid.dir/modifier/MarchingCubes.cpp.o
       > [ 51%] Building CXX object src/ovito/grid/CMakeFiles/Grid.dir/io/VTKVoxelGridExporter.cpp.o
       > [ 52%] Building CXX object src/ovito/grid/CMakeFiles/Grid.dir/io/ParaViewVTIGridImporter.cpp.o
       > [ 52%] Building CXX object src/ovito/grid/CMakeFiles/Grid.dir/io/ParaViewVTSGridImporter.cpp.o
       > [ 52%] Building CXX object src/ovito/grid/CMakeFiles/Grid.dir/io/LAMMPSGridDumpImporter.cpp.o
       > [ 52%] Building CXX object src/ovito/grid/CMakeFiles/Grid.dir/modifier/VoxelGridReplicateModifierDelegate.cpp.o
       > [ 52%] Building CXX object src/ovito/grid/CMakeFiles/Grid.dir/modifier/VoxelGridAffineTransformationModifierDelegate.cpp.o
       > [ 52%] Building CXX object src/ovito/grid/CMakeFiles/Grid.dir/modifier/VoxelGridColorCodingModifierDelegate.cpp.o
       > [ 52%] Building CXX object src/ovito/grid/CMakeFiles/Grid.dir/modifier/VoxelGridComputePropertyModifierDelegate.cpp.o
       > [ 52%] Building CXX object src/ovito/grid/CMakeFiles/Grid.dir/modifier/VoxelGridSliceModifierDelegate.cpp.o
       > make[1]: *** [CMakeFiles/Makefile2:2006: src/ovito/gui/desktop/CMakeFiles/Gui.dir/all] Error 2
       > make[1]: *** Waiting for unfinished jobs....
       > [ 53%] Linking CXX shared library ../../../lib/ovito/plugins/Grid.so
       > [ 53%] Built target Grid
       > make: *** [Makefile:146: all] Error 2
       For full logs, run:
         nix log /nix/store/v4kxd4ggiwh7mgksaw912w1igfz9a502-ovito-3.11.1.drv
```
#### Full build output [here](https://pastebin.com/key0gUjH).

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.26, NixOS, 25.05 (Warbler), 25.05.20250504.979daf3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/708n1gvb7yizlay48z15cx51ciicvv2a-source`
```

### Notify maintainers

@twhitehead @CHN-beta

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/404853
