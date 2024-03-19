From: "foolnotion" <foolnotion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar: fix build without cava support
Date: Tue, 19 Mar 2024 10:33:35 +0000
Message-ID: <296865.c2006750879@nixpkgs.nixlore.dev>
In-Reply-To: <296865@nixpkgs.nixlore.dev>
References: <296865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296865#issuecomment-2006750879
X-GitHub-Login: foolnotion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still fails for me using nixpkgs rev 721901cf20e147ebba7873e399f1b3f9f87a4dee (so also including 68387ddaeb11b1aa78fa9da3eac9c856b561898a)

```
Running phase: configurePhase
mesonConfigurePhase flags: --prefix=/nix/store/yc8xyj8cdqjfh9pszzw64kwcclxy3fv3-waybar-0.10.0 --libdir=/nix/store/yc8xyj8cdqjfh9pszzw64kwccl>
The Meson build system
Version: 1.3.2
Source dir: /build/source
Build dir: /build/source/build
Build type: native build
Project name: waybar
Project version: 0.10.0
C compiler for the host machine: gcc (gcc 13.2.0 "gcc (GCC) 13.2.0")
C linker for the host machine: gcc ld.bfd 2.41
C++ compiler for the host machine: g++ (gcc 13.2.0 "g++ (GCC) 13.2.0")
C++ linker for the host machine: g++ ld.bfd 2.41
Host machine cpu family: x86_64
Host machine cpu: x86_64
Compiler for C++ supports link arguments -lc++fs: NO 
Compiler for C++ supports link arguments -lstdc++fs: YES 
Program git found: NO
Checking if "nl_langinfo with _NL_TIME_WEEK_1STDAY, _NL_TIME_FIRST_WEEKDAY" : links: YES 
Run-time dependency threads found: YES
Found pkg-config: YES (/nix/store/a3752l19hc76dmzh1wgrxbsxh6lfx67z-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency fmt found: YES 10.2.1
Run-time dependency spdlog found: YES 1.13.0
Run-time dependency wayland-client found: YES 1.22.0
Run-time dependency wayland-cursor found: YES 1.22.0
Run-time dependency wayland-protocols found: YES 1.33
Run-time dependency gtkmm-3.0 found: YES 3.24.8
Run-time dependency dbusmenu-gtk3-0.4 found: YES 16.04.0
Run-time dependency gio-unix-2.0 found: YES 2.78.4
Run-time dependency jsoncpp found: YES 1.9.5
Run-time dependency sigc++-2.0 found: YES 2.12.1
Did not find CMake 'cmake'
Found CMake: NO
Run-time dependency libinotify found: NO (tried pkgconfig and cmake)
Run-time dependency epoll-shim found: NO (tried pkgconfig and cmake)
Run-time dependency libinput found: YES 1.25.0
Run-time dependency libnl-3.0 found: YES 3.8.0
Run-time dependency libnl-genl-3.0 found: YES 3.8.0
Run-time dependency upower-glib found: YES 1.90.2
Run-time dependency libpipewire-0.3 found: YES 1.0.3
Run-time dependency playerctl found: YES 2.4.1
Run-time dependency libpulse found: YES 17.0
Run-time dependency libudev found: YES 255
Run-time dependency libevdev found: YES 1.13.1
Run-time dependency libmpdclient found: YES 2.22
Run-time dependency xkbregistry found: YES 1.5.0
Run-time dependency jack found: YES 1.9.22
Run-time dependency wireplumber-0.4 found: NO (tried pkgconfig)

meson.build:95:17: ERROR: Dependency "wireplumber-0.4" not found, tried pkgconfig
```

**Later edit:**
This may be related to something else: `wireplumber` as waybar does compile when overriden with `wireplumberSupport = false`.
