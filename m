From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] vapoursynth-mvtools: 23 -> 24, move to by-name and reformat
Date: Sat, 14 Sep 2024 10:22:53 +0000
Message-ID: <341794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341794
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Version bump

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
  - [x] Tested as usual with
     ```
     nix build -f. mpv --arg overlays '[(self: super: { mpv-unwrapped = super.mpv-unwrapped.override { vapoursynthSupport = true; vapoursynth = self.vapoursynth.withPlugins [ self.vapoursynth-mvtools ]; }; })]'
    ```
    and this filter

    ```
    import vapoursynth as vs
    import sys

    clip = video_in
    dst_fps = int(display_fps)

    if isinstance(video_in, bytes):
        # vspipe
        clip = vs.core.ffms2.Source(source=video_in)
    else:
        # mpv
        clip = video_in

    # Interpolating to fps higher than 60 is too CPU-expensive, smoothmotion can handle the rest.
    if int(container_fps) < 60:
        src_fps_num = int(int(container_fps) * 10**8)
        src_fps_den = 10**8
        dst_fps_num = int(dst_fps * 10**4)
        dst_fps_den = 10**4

        # Needed because clip FPS is missing
        clip = vs.core.std.AssumeFPS(clip, fpsnum=src_fps_num, fpsden=src_fps_den)
        print("Reflowing {:.1f}Hz → {:.1f}Hz".format(src_fps_num/src_fps_den,
                                            dst_fps_num/dst_fps_den))

        sup  = vs.core.mv.Super(clip, pel=2, hpad=16, vpad=16)
        bvec = vs.core.mv.Analyse(sup, blksize=16, isb=True , chroma=True, search=3, searchparam=1)
        fvec = vs.core.mv.Analyse(sup, blksize=16, isb=False, chroma=True, search=3, searchparam=1)
        clip = vs.core.mv.BlockFPS(clip, sup, bvec, fvec, num=dst_fps_num, den=dst_fps_den, mode=1, thscd2=12)

    clip.set_output()
    ```
- [x] Tested compilation of all packages that depend on this change (just vapoursynth-mvtools)
- [x] Tested basic functionality of all binary files (none, it's a library)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/341794
base-commit: 19710730d7fe0e0e862023bc9934ca770a049306
