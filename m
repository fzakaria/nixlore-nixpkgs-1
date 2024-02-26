From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gamescope
Date: Mon, 26 Feb 2024 06:28:38 +0000
Message-ID: <291505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291505
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:

In my flake.nix:
```
{ ... }:

{
  programs.steam = {
    enable = true;
    gamescopeSession.enable = true;
    # remotePlay.openFirewall = true; # Open ports in the firewall for Steam Remote Play
    # dedicatedServer.openFirewall = true; # Open ports in the firewall for Source Dedicated Server
  };

  programs.gamescope.enable = true;
  # programs.gamescope.capSysNice = true;

  programs.gamemode.enable = true;
}
```
### Build log
```
building '/nix/store/icz0i0znnzf5yx3vrjki8g1h056h8sdj-gamescope-3.14.2.drv'...
gamescope> Running phase: unpackPhase
gamescope> unpacking source archive /nix/store/9qjg2vpnnk4abkc5zasfz2c8pbpj2dqr-source
gamescope> source root is source
gamescope> Running phase: patchPhase
gamescope> applying patch /nix/store/6n6fp7n4yjhi7nrzq80jwhvxq5lf9hkf-use-pkgconfig.patch
gamescope> patching file meson.build
gamescope> applying patch /nix/store/fbijw6qf0b1h2frv275x36wa9vavasbx-shaders-path.patch
gamescope> patching file src/reshade_effect_manager.cpp
gamescope> substituteStream(): WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'src/reshade_effect_manager.cpp')
gamescope> Running phase: updateAutotoolsGnuConfigScriptsPhase
gamescope> Running phase: configurePhase
gamescope> mesonConfigurePhase flags: --prefix=/nix/store/ns708l1yam9d849fwd131c4prxl04jmk-gamescope-3.14.2 --libdir=/nix/store/ns708l1yam9d849fwd131c4prxl04jmk-gamescope-3.14.2/lib --libexecdir=/nix/store/ns708l1yam9d849fwd131c4prxl04jmk-gamescope-3.14.2/libexec --bindir=/nix/store/ns708l1yam9d849fwd131c4prxl04jmk-gamescope-3.14.2/bin --sbindir=/nix/store/ns708l1yam9d849fwd131c4prxl04jmk-gamescope-3.14.2/sbin --includedir=/nix/store/ns708l1yam9d849fwd131c4prxl04jmk-gamescope-3.14.2/include --mandir=/nix/store/ns708l1yam9d849fwd131c4prxl04jmk-gamescope-3.14.2/share/man --infodir=/nix/store/ns708l1yam9d849fwd131c4prxl04jmk-gamescope-3.14.2/share/info --localedir=/nix/store/ns708l1yam9d849fwd131c4prxl04jmk-gamescope-3.14.2/share/locale -Dauto_features=enabled -Dwrap_mode=nodownload --buildtype=plain -Denable_gamescope=true -Denable_gamescope_wsi_layer=false
gamescope> The Meson build system
gamescope> Version: 1.3.1
gamescope> Source dir: /build/source
gamescope> Build dir: /build/source/build
gamescope> Build type: native build
gamescope> Project name: gamescope
gamescope> Project version: undefined
gamescope> C compiler for the host machine: gcc (gcc 13.2.0 "gcc (GCC) 13.2.0")
gamescope> C linker for the host machine: gcc ld.bfd 2.40
gamescope> C++ compiler for the host machine: g++ (gcc 13.2.0 "g++ (GCC) 13.2.0")
gamescope> C++ linker for the host machine: g++ ld.bfd 2.40
gamescope> Host machine cpu family: x86_64
gamescope> Host machine cpu: x86_64
gamescope> Compiler for C++ supports arguments -Wno-unused-parameter: YES
gamescope> Compiler for C++ supports arguments -Wno-missing-field-initializers: YES
gamescope> Compiler for C++ supports arguments -Wno-c99-designator: NO
gamescope> Compiler for C++ supports arguments -Wno-invalid-offsetof: YES
gamescope> Compiler for C++ supports arguments -Wno-unused-const-variable: YES
gamescope> Compiler for C++ supports arguments -Wno-volatile: YES
gamescope> Compiler for C++ supports arguments -Wno-deprecated-volatile: NO
gamescope> Compiler for C++ supports arguments -Wno-ignored-qualifiers: YES
gamescope> Compiler for C++ supports arguments -Wno-missing-braces: YES
gamescope> Compiler for C++ supports arguments -ffast-math: YES
gamescope> Found pkg-config: YES (/nix/store/knxv5h4hsh86c649rabd6dqfd97kwp5d-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
gamescope> Run-time dependency libpipewire-0.3 found: YES 1.0.3
gamescope> Library rt found: YES
gamescope> Run-time dependency hwdata found: YES 0.378
gamescope> Run-time dependency x11 found: YES 1.8.7
gamescope> Run-time dependency wayland-client found: YES 1.22.0
gamescope> Run-time dependency vulkan found: YES 1.3.275
gamescope> Run-time dependency openvr found: YES 2.2.3
gamescope> Check usable header "vulkan/vulkan.h" with dependency vulkan: YES
gamescope> Build-time dependency wayland-scanner found: YES 1.22.0
gamescope> Program /nix/store/2kncw17a1k3jsni4n45qyz1xvjx94nc1-wayland-1.22.0-bin/bin/wayland-scanner found: YES (/nix/store/2kncw17a1k3jsni4n45qyz1xvjx94nc1-wayland-1.22.0-bin/bin/wayland-scanner)
gamescope> Run-time dependency wayland-protocols found: YES 1.33
gamescope> Run-time dependency xdamage found: YES 1.1.6
gamescope> Run-time dependency xcomposite found: YES 0.4.6
gamescope> Run-time dependency xcursor found: YES 1.2.1
gamescope> Run-time dependency xrender found: YES 0.9.11
gamescope> Run-time dependency xext found: YES 1.3.5
gamescope> Run-time dependency xfixes found: YES 6.0.1
gamescope> Run-time dependency xxf86vm found: YES 1.1.5
gamescope> Run-time dependency xtst found: YES 1.2.4
gamescope> Run-time dependency xres found: YES 1.2.2
gamescope> Run-time dependency xmu found: YES 1.1.4
gamescope> Run-time dependency xi found: YES 1.8.1
gamescope> Run-time dependency libdrm found: YES 2.4.120
gamescope> Run-time dependency wayland-server found: YES 1.22.0
gamescope> Dependency wayland-protocols found: YES 1.33 (cached)
gamescope> Run-time dependency xkbcommon found: YES 1.5.0
gamescope> Run-time dependency threads found: YES
gamescope> Run-time dependency libcap found: YES 2.69
gamescope> Did not find CMake 'cmake'
gamescope> Found CMake: NO
gamescope> Run-time dependency epoll-shim found: NO (tried pkgconfig and cmake)
gamescope> Run-time dependency glm found: YES 0.9.9.8
gamescope> Run-time dependency sdl2 found: YES 2.28.5
gamescope> Run-time dependency stb found: YES 1
gamescope> Run-time dependency libavif found: YES 1.0.3
gamescope> Dependency wlroots found: NO found 0.18.0-dev but need: '< 0.18.0' ; matched: '>= 0.17.0'
gamescope> Run-time dependency wlroots found: NO (tried pkgconfig and cmake)
gamescope> Looking for a fallback subproject for the dependency wlroots
gamescope> Executing subproject wlroots
gamescope> wlroots| Project name: wlroots
gamescope> wlroots| Project version: 0.17.0
gamescope> wlroots| C compiler for the host machine: gcc (gcc 13.2.0 "gcc (GCC) 13.2.0")
gamescope> wlroots| C linker for the host machine: gcc ld.bfd 2.40
gamescope> wlroots| Compiler for C supports arguments -Wundef: YES
gamescope> wlroots| Compiler for C supports arguments -Wlogical-op: YES
gamescope> wlroots| Compiler for C supports arguments -Wmissing-include-dirs: YES
gamescope> wlroots| Compiler for C supports arguments -Wold-style-definition: YES
gamescope> wlroots| Compiler for C supports arguments -Wpointer-arith: YES
gamescope> wlroots| Compiler for C supports arguments -Winit-self: YES
gamescope> wlroots| Compiler for C supports arguments -Wstrict-prototypes: YES
gamescope> wlroots| Compiler for C supports arguments -Wimplicit-fallthrough=2: YES
gamescope> wlroots| Compiler for C supports arguments -Wendif-labels: YES
gamescope> wlroots| Compiler for C supports arguments -Wstrict-aliasing=2: YES
gamescope> wlroots| Compiler for C supports arguments -Woverflow: YES
gamescope> wlroots| Compiler for C supports arguments -Wmissing-prototypes: YES
gamescope> wlroots| Compiler for C supports arguments -Walloca: YES
gamescope> wlroots| Compiler for C supports arguments -Wno-missing-braces: YES
gamescope> wlroots| Compiler for C supports arguments -Wno-missing-field-initializers: YES
gamescope> wlroots| Compiler for C supports arguments -Wno-unused-parameter: YES
gamescope> wlroots| Compiler for C supports arguments -fmacro-prefix-map=/prefix/to/hide=: YES
gamescope> wlroots| Dependency wayland-server found: YES 1.22.0 (cached)
gamescope> wlroots| Dependency libdrm found: YES 2.4.120 (cached)
gamescope> wlroots| Dependency xkbcommon found: YES 1.5.0 (cached)
gamescope> wlroots| Run-time dependency pixman-1 found: YES 0.43.2
gamescope> wlroots| Library m found: YES
gamescope> wlroots| Library rt found: YES
gamescope> wlroots| Dependency wayland-protocols found: YES 1.33 (cached)
gamescope> wlroots| Dependency wayland-scanner found: YES 1.22.0 (cached)
gamescope> wlroots| Program /nix/store/2kncw17a1k3jsni4n45qyz1xvjx94nc1-wayland-1.22.0-bin/bin/wayland-scanner found: YES (/nix/store/2kncw17a1k3jsni4n45qyz1xvjx94nc1-wayland-1.22.0-bin/bin/wayland-scanner)
gamescope> wlroots| Has header "linux/dma-buf.h" : YES
gamescope> wlroots| Dependency pixman-1 found: YES 0.43.2 (cached)
gamescope> wlroots| Run-time dependency libudev found: YES 255
gamescope> wlroots| Run-time dependency libseat found: NO (tried pkgconfig and cmake)
gamescope> wlroots| Looking for a fallback subproject for the dependency libseat
gamescope> wlroots| Message: Required for session support.
gamescope> subprojects/wlroots/backend/session/meson.build:3:10: ERROR: Neither a subproject directory nor a seatd.wrap file was found.
gamescope> A full log can be found at /build/source/build/meson-logs/meson-log.txt
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

cc @nrdxp @PedroHLC @Scrumplex @zhaofengli @K900

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.4-zen1, NixOS, 24.05 (Uakari), 24.05.20240215.a4d4fe8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/291505
