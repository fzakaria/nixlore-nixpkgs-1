From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] anki: 24.11 -> 25.02.5
Date: Mon, 24 Mar 2025 15:20:34 +0000
Message-ID: <392737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392737
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #395496

Upstream release: https://github.com/ankitects/anki/releases/tag/25.02.5

This update is a bit more involved than previous ones because the `yarn.lock` updated to a new yarn-berry format.

On my machine, this does give graphics errors until I `echo software > ~/.local/share/Anki2/gldriver6`.

I'm fairly confident that isn't actually an anki issue, but rather a qt and/or graphics driver issue on my machine, so I think it's probably okay to continue on regardless?

It's common enough upstream even has docs for it: https://docs.ankiweb.net/platform/linux/display-issues.html

```
[78397:78459:0428/000959.383654:ERROR:angle_platform_impl.cc(44)] ImageEGL.cpp:112 (operator()): eglCreateImage failed with 0x00003003
ERR: ImageEGL.cpp:112 (operator()): eglCreateImage failed with 0x00003003
[78397:78459:0428/000959.383668:ERROR:scoped_egl_image.cc(23)] Failed to create EGLImage: EGL_SUCCESS
[78397:78459:0428/000959.383673:ERROR:native_pixmap_egl_binding.cc(118)] Unable to initialize binding from pixmap
[78397:78459:0428/000959.383684:ERROR:ozone_image_backing.cc(309)] OzoneImageBacking::ProduceSkiaGanesh failed to create GL representation
[78397:78459:0428/000959.383688:ERROR:shared_image_manager.cc(255)] SharedImageManager::ProduceSkia: Trying to produce a Skia representation from an incompatible backing: OzoneImageBacking
[78397:78459:0428/000959.383692:ERROR:native_skia_output_device.cpp(261)] ProduceSkia() failed.
....
[78397:78459:0428/000959.398132:ERROR:skia_output_surface_impl_on_gpu.cc(2264)] Failed to make current.
Received signal 11 SEGV_MAPERR 0007f35d4029
```

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/392737
base-commit: 69428d2c6f534dee8623c53c53aee52f8789dee0
