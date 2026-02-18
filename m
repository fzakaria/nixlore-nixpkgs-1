From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] fmodstudio: init at 2.03.16
Date: Wed, 18 Feb 2026 17:48:25 +0000
Message-ID: <491823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491823
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260218174825.T0Pf1-YH1drdnwWP5PO3YOOlJh4g9_R5MT3g3G5FiXg@z>

resolves: #437153

There is already an open [PR](https://github.com/NixOS/nixpkgs/pull/413330) for this package, but my reasons for creating a new one are:
- It was last updated 8 months ago and packages an older version (`2.03.08`)
- The packaged `fmodstudio` does not run on Wayland
- It copies all the shared objects from the .deb file's lib/ directory, rather than using library derivations already available in nixpkgs

This PR reuses nixpkgs libraries wherever possible and only copies the proprietary ones (`libstudio.so` and `libfsbvorbis.so`), reducing the total closure size from 380MB to 116MB.

---
## `deepbindShimHook`
One problem I encountered was `libfsbvorbis.so`, one of the proprietary libraries, statically bundles a custom vorbis encoder but exports symbols with the same names as the system `libvorbis.so.0` (e.g. `vorbis_book_encode`, `floor1_encode`, `vorbis_analysis`). Because this PR replaces the bundled Qt/ffmpeg stack with nixpkgs equivalents, `libvorbis.so.0` is now loaded into the process via `qtwebengine` -> `ffmpeg`.

When `libfsbvorbis.so` is `dlopen()`'d at bank build time, its internal calls to bundled vorbis functions are resolved through the ELF dynamic linker's global scope. The linker finds the system `libvorbis.so.0` definitions first (loaded earlier by qtwebengine) and this ABI mismatch causes a segmentation fault.

I tried:
- `patchelf --rename-dynamic-symbols` (requires `patchelfUnstable`): Renaming conflicting symbols breaks `libstudio.so`, which uses `dlsym()` to look up the encoder's entry points by name at runtime, not just via ELF `DT_NEEDED` references. Since the `dlsym()` lookups are embedded in the proprietary binary, we can't know all the symbol names it expects.
- ELF `DT_FLAGS_1` patching: `RTLD_DEEPBIND` has no corresponding bit in `DT_FLAGS_1`. There is no way to achieve deepbind behavior through ELF metadata alone; it can only be applied at `dlopen()` time.
- Copying all bundled libraries: This works but defeats the purpose of using nixpkgs dependencies (inflates closure size by ~3x and loses security updates).

The solution: `deepbindShimHook`
The fix is an `LD_PRELOAD` shim that intercepts `dlopen()` and adds the `RTLD_DEEPBIND` flag when the specified libraries (only `libfsbvorbis.so` in this case) are loaded. `RTLD_DEEPBIND` tells the dynamic linker to search the loaded library's own symbols before the global scope, preventing interposition.

Since this is a general problem that can affect any proprietary package bundling common libraries (e.g. libvorbis, libpng, zlib) while also depending on nixpkgs libraries that pull in system copies of the same, I've implemented the shim as a reusable setup hook: `deepbindShimHook`.

Usage:
```nix
{
  nativeBuildInputs = [ deepbindShimHook ];
  deepbindHookLibraries = [ "libfsbvorbis" ];
}
```
The hook:
1. Compiles a small C shim during `preFixup` that adds `RTLD_DEEPBIND` to `dlopen()` calls matching the specified library names
2. Auto-detects the active wrapping mechanism (`wrapQtAppsHook` / `wrapGAppsHook` / `makeWrapper`) and injects the shim via `LD_PRELOAD`

While the hook does not depend on `fmodstudio`, I currently put it under `pkgs/by-name/fm/fmodstudio/` because I am not sure whether it will ever be needed for a different package[^1] or is this a generally good approach.

[^1]: the fact that this was not needed until now makes me believe this might be a very unique situation or that I might be missing something.

---

I am not an audio engineer, but I confirmed these (on Wayland):
- example project builds
- quick start tutorial works and builds
- built-in scripts works
- built-in user manual works

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/491823
base-commit: 1d6cee4721df67271234efa36ccb4851eec95085
