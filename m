From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: manaplus
Date: Thu, 07 Nov 2024 18:17:29 +0000
Message-ID: <354289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354289
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Build the manaplus package from current nixpkgs on x86_64-linux (probably others too).

### Build log

https://hydra.nixos.org/build/246200192/nixlog/1

Basically this is the relevant snippet:
```text
checking for SDL_Init in -lSDL2... no
configure: error:  *** Unable to find SDL2 library (http://www.libsdl.org/)
```
Stemming from the [corresponding SDL_Init check in the upstream configure script](https://gitlab.com/manaplus/manaplus/-/blob/v2.1.3.17/configure.ac?ref_type=tags#L307).

### Additional context

There is a tracking issue for some SDL changes that were made a while ago listing manaplus as affected:

- #318323

Reading through the [changelog for the diff](https://hydra.nixos.org/api/scmdiff?branch=&rev1=eac41319b4bfb130f6143e138fc3af40b01cdffe&uri=https%3A%2F%2Fgithub.com%2FNixOS%2Fnixpkgs.git&type=git&rev2=cdcd061e7f312304de5391bf2a01d8c705206eaf) for the [last working](https://hydra.nixos.org/build/243782906) and [first broken](https://hydra.nixos.org/build/246200192) builds in hydra there isn't much for SDL2, but SDL_mixer is mentioned a few times and digging deeper into what actually fails it looks like it's got something to do with the audio:

config.log section
```text
manaplus> configure:8946: checking for SDL_Init in -lSDL2
manaplus> configure:8968: g++ -o conftest -g -O2  -I/nix/store/cir85maag3aj3sddq35y59m0wmcr50wk-zlib-1.3.1-dev/include -I/nix/store/w4fjaz34v3w4wipnh3inbdpzss43cx59-libpng-apng-1.6.43-dev/include/libpng16 -I/nix/store/gkbccxsz65gvmyyk2v72svl4rf50572r-SDL2-2.30.6-dev/include/SDL2 -I/nix/store/gkbccxsz65gvmyyk2v72svl4rf50572r-SDL2-2.30.6-dev/include/SDL2 -I/nix/store/gkbccxsz65gvmyyk2v72svl4rf50572r-SDL2-2.30.6-dev/include/SDL2 -I/nix/store/x0gy555ng7ffgwxygl8msgw5x48qp5hl-SDL2_image-2.8.2/include/SDL2 -I/nix/store/x0gy555ng7ffgwxygl8msgw5x48qp5hl-SDL2_image-2.8.2/include/SDL2 -I/nix/store/xn99fy94hz1k1q54bjw1pbsbqb7228dv-SDL2_ttf-2.22.0/include/SDL2 -I/nix/store/xn99fy94hz1k1q54bjw1pbsbqb7228dv-SDL2_ttf-2.22.0/include/SDL2 -I/nix/store/vi2nrhm1yjhrvxp63qff8lhqisv3asaq-SDL2_mixer-2.8.0-dev/include/SDL2 -I/nix/store/vi2nrhm1yjhrvxp63qff8lhqisv3asaq-SDL2_mixer-2.8.0-dev/include/SDL2 -I/nix/store/0d8pgsjwdchkvv3n05kpbmfncflls064-SDL2_net-2.2.0-dev/include/SDL2 -I/nix/store/0d8pgsjwdchkvv3n05kpbmfncflls064-SDL2_net-2.2.0-dev/include/SDL2 -I/nix/store/g8ybq8149g9qcql22f3wn6j8nxlcgpi0-SDL2_gfx-1.0.4-dev/include/SDL2 -I/nix/store/g8ybq8149g9qcql22f3wn6j8nxlcgpi0-SDL2_gfx-1.0.4-dev/include/SDL2 -I/nix/store/gkbccxsz65gvmyyk2v72svl4rf50572r-SDL2-2.30.6-dev/include/SDL2 -I/nix/store/gkbccxsz65gvmyyk2v72svl4rf50572r-SDL2-2.30.6-dev/include/SDL2 -I/nix/store/x0gy555ng7ffgwxygl8msgw5x48qp5hl-SDL2_image-2.8.2/include/SDL2 -I/nix/store/x0gy555ng7ffgwxygl8msgw5x48qp5hl-SDL2_image-2.8.2/include/SDL2 -I/nix/store/xn99fy94hz1k1q54bjw1pbsbqb7228dv-SDL2_ttf-2.22.0/include/SDL2 -I/nix/store/xn99fy94hz1k1q54bjw1pbsbqb7228dv-SDL2_ttf-2.22.0/include/SDL2 -I/nix/store/vi2nrhm1yjhrvxp63qff8lhqisv3asaq-SDL2_mixer-2.8.0-dev/include/SDL2 -I/nix/store/vi2nrhm1yjhrvxp63qff8lhqisv3asaq-SDL2_mixer-2.8.0-dev/include/SDL2 -I/nix/store/0d8pgsjwdchkvv3n05kpbmfncflls064-SDL2_net-2.2.0-dev/include/SDL2 -I/nix/store/0d8pgsjwdchkvv3n05kpbmfncflls064-SDL2_net-2.2.0-dev/include/SDL2 -I/nix/store/g8ybq8149g9qcql22f3wn6j8nxlcgpi0-SDL2_gfx-1.0.4-dev/include/SDL2 -I/nix/store/g8ybq8149g9qcql22f3wn6j8nxlcgpi0-SDL2_gfx-1.0.4-dev/include/SDL2 -D_REENTRANT -D_REENTRANT -I/nix/store/gkbccxsz65gvmyyk2v72svl4rf50572r-SDL2-2.30.6-dev/include -I/nix/store/gkbccxsz65gvmyyk2v72svl4rf50572r-SDL2-2.30.6-dev/include/SDL2 -I/nix/store/x0gy555ng7ffgwxygl8msgw5x48qp5hl-SDL2_image-2.8.2/include/SDL2 -D_REENTRANT -I/nix/store/gkbccxsz65gvmyyk2v72svl4rf50572r-SDL2-2.30.6-dev/include -I/nix/store/gkbccxsz65gvmyyk2v72svl4rf50572r-SDL2-2.30.6-dev/include/SDL2 -I/nix/store/vi2nrhm1yjhrvxp63qff8lhqisv3asaq-SDL2_mixer-2.8.0-dev/include/SDL2 -D_REENTRANT -I/nix/store/gkbccxsz65gvmyyk2v72svl4rf50572r-SDL2-2.30.6-dev/include -I/nix/store/gkbccxsz65gvmyyk2v72svl4rf50572r-SDL2-2.30.6-dev/include/SDL2 -I/nix/store/0d8pgsjwdchkvv3n05kpbmfncflls064-SDL2_net-2.2.0-dev/include/SDL2 -D_REENTRANT -I/nix/store/gkbccxsz65gvmyyk2v72svl4rf50572r-SDL2-2.30.6-dev/include -I/nix/store/gkbccxsz65gvmyyk2v72svl4rf50572r-SDL2-2.30.6-dev/include/SDL2 -I/nix/store/xn99fy94hz1k1q54bjw1pbsbqb7228dv-SDL2_ttf-2.22.0/include/SDL2  conftest.cpp -lSDL2   -L/nix/store/ncjma3lhr1sf6mqaczl9mfhjmp6ix58w-zlib-1.3.1/lib -lz -L/nix/store/d497qsaaabx4nqchkrrzvaimad6mp22l-libpng-apng-1.6.43/lib -lpng16 -L/nix/store/41pqbdhkm0dl3rxhqsjhrb6a3d6slr34-SDL2-2.30.6/lib -Wl,-rpath,/nix/store/41pqbdhkm0dl3rxhqsjhrb6a3d6slr34-SDL2-2.30.6/lib -Wl,--enable-new-dtags -lSDL2 -L/nix/store/41pqbdhkm0dl3rxhqsjhrb6a3d6slr34-SDL2-2.30.6/lib -L/nix/store/x0gy555ng7ffgwxygl8msgw5x48qp5hl-SDL2_image-2.8.2/lib -lSDL2_image -Wl,-rpath,/nix/store/41pqbdhkm0dl3rxhqsjhrb6a3d6slr34-SDL2-2.30.6/lib -Wl,--enable-new-dtags -lSDL2 -L/nix/store/41pqbdhkm0dl3rxhqsjhrb6a3d6slr34-SDL2-2.30.6/lib -L/nix/store/akvl4db43qwai772jmjk9g3wimyykb84-SDL2_mixer-2.8.0/lib -lSDL2_mixer -Wl,-rpath,/nix/store/41pqbdhkm0dl3rxhqsjhrb6a3d6slr34-SDL2-2.30.6/lib -Wl,--enable-new-dtags -lSDL2 -L/nix/store/41pqbdhkm0dl3rxhqsjhrb6a3d6slr34-SDL2-2.30.6/lib -L/nix/store/kxgmifi12mdvikvh025afaka1glm92mx-SDL2_net-2.2.0/lib -lSDL2_net -Wl,-rpath,/nix/store/41pqbdhkm0dl3rxhqsjhrb6a3d6slr34-SDL2-2.30.6/lib -Wl,--enable-new-dtags -lSDL2 -L/nix/store/41pqbdhkm0dl3rxhqsjhrb6a3d6slr34-SDL2-2.30.6/lib -L/nix/store/xn99fy94hz1k1q54bjw1pbsbqb7228dv-SDL2_ttf-2.22.0/lib -lSDL2_ttf -Wl,-rpath,/nix/store/41pqbdhkm0dl3rxhqsjhrb6a3d6slr34-SDL2-2.30.6/lib -Wl,--enable-new-dtags -lSDL2 >&5
manaplus> /nix/store/pbixrqd120nnw8a0ygfpm3mnwlr1mbj7-binutils-2.43.1/bin/ld: /nix/store/70ma3rcxg1hbxgfias1rwp3y7cx3dg3p-libjack2-1.9.22/lib/libjack.so.0: undefined reference to `std::ios_base_library_init()@GLIBCXX_3.4.32'
manaplus> collect2: error: ld returned 1 exit status
manaplus> configure:8968: $? = 1
```
Now if I remove the SDL_mixer dependency the build fails of course however:
```text
manaplus> Package SDL2_mixer was not found in the pkg-config search path.
manaplus> Perhaps you should add the directory containing `SDL2_mixer.pc'
manaplus> to the PKG_CONFIG_PATH environment variable
manaplus> No package 'SDL2_mixer' found
manaplus> Package SDL2_mixer was not found in the pkg-config search path.
manaplus> Perhaps you should add the directory containing `SDL2_mixer.pc'
manaplus> to the PKG_CONFIG_PATH environment variable
manaplus> No package 'SDL2_mixer' found
manaplus> checking for SDL_Init in -lSDL2... yes
manaplus> checking for IMG_LoadPNG_RW in -lSDL2_image... yes
manaplus> checking for TTF_Quit in -lSDL2_ttf... yes
manaplus> checking for Mix_OpenAudio in -lSDL2_mixer... no
manaplus> configure: error:  *** Unable to find SDL2_mixer library (http://www.libsdl.org/projects/SDL_mixer/)
```
If you look closely you'll find that the SDL_Init check now passes, casting further suspicion on the line from the more lengthy *config.log* from before:
```text
/nix/store/pbixrqd120nnw8a0ygfpm3mnwlr1mbj7-binutils-2.43.1/bin/ld: /nix/store/70ma3rcxg1hbxgfias1rwp3y7cx3dg3p-libjack2-1.9.22/lib/libjack.so.0: undefined reference to `std::ios_base_library_init()@GLIBCXX_3.4.32'
```
The weirdest thing is, if I open a sandboxed shell (bwrap magic) and run `nix develop` on the same commit and then `genericBuild` it actually builds?!

I'm not a C++ person, I have no idea why there'd be a GLIBCXX mismatch for libjack2, either way it looks like it could be something affecting more packages than *manaplus*.

### Notify maintainers

Package is unmaintained, though I'm inclined to ping the libjack2 maintainers, but since this is low-prio as far as I can tell I won't.

### Metadata

(I mean, [it happens in hydra](https://hydra.nixos.org/eval/1809795?filter=manaplus&compare=1809780&full=#tabs-still-fail))

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.59, NixOS, 24.05 (Uakari), 24.05`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1-pre20240926-4422a64
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/benaryorg/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/benaryorg/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/benaryorg/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/benaryorg/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/bwrx2apv117ad62vd2ya0gc56jy0ak31-lix-2.91.1-pre20240926-4422a64/share`
 - nixpkgs: `/nix/store/b309kyd5hrvrrf5z5xbqglmb1hhm8n6p-source`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/354289
